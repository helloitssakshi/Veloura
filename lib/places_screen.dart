import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'theme.dart';
import 'data.dart';

List<Map<String, String>> globalFavourites = [];

class PlacesScreen extends StatefulWidget {
  final MoodData mood;
  final VoidCallback toggleTheme;

  const PlacesScreen({
    super.key,
    required this.mood,
    required this.toggleTheme,
  });

  @override
  State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  void _toggleFav(Place place) {
    setState(() {
      final exists = globalFavourites.any((f) => f['name'] == place.name);
      if (exists) {
        globalFavourites.removeWhere((f) => f['name'] == place.name);
      } else {
        globalFavourites.add({
          'name': place.name,
          'meta': place.meta,
          'mood': widget.mood.mood,
          'mapsUrl': place.mapsUrl,
        });
      }
    });
  }

  Future<void> _openMap(String url) async {
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      final geoUri = Uri.parse('geo:0,0?q=${Uri.encodeComponent(url)}');
      await launchUrl(geoUri, mode: LaunchMode.externalApplication);
    }
  }

  void _openFavourites() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _FavouritesSheet(
        txtColor: _txtColor,
        bgColor: _bgColor,
        onRemove: (name) {
          setState(() {
            globalFavourites.removeWhere((f) => f['name'] == name);
          });
        },
      ),
    );
  }

  void _openShare() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ShareSheet(
        mood: widget.mood,
        txtColor: _txtColor,
        bgColor: _bgColor,
      ),
    );
  }

  Color get _bgColor =>
      moodBgColors[widget.mood.mood] ?? const Color(0xFFF2EEE8);
  Color get _txtColor =>
      moodTextColors[widget.mood.mood] ?? const Color(0xFF332202);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                            color: _txtColor.withOpacity(0.25),
                            width: 0.5),
                      ),
                      child: Text('← Back',
                          style: GoogleFonts.jost(
                              color: _txtColor,
                              fontSize: 10,
                              letterSpacing: 2)),
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: _openFavourites,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: _txtColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                            color: _txtColor.withOpacity(0.2),
                            width: 0.5),
                      ),
                      child: Text('♡ Saved',
                          style: GoogleFonts.jost(
                              color: _txtColor,
                              fontSize: 10,
                              letterSpacing: 1.5)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _openShare,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: _txtColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                            color: _txtColor.withOpacity(0.2),
                            width: 0.5),
                      ),
                      child: Text('↗ Share vibe',
                          style: GoogleFonts.jost(
                              color: _txtColor,
                              fontSize: 10,
                              letterSpacing: 1.5)),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
              child: Row(
                children: [
                  Text(widget.mood.emoji,
                      style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 10),
                  Text(
                    widget.mood.heading,
                    style: GoogleFonts.cormorantGaramond(
                      color: _txtColor,
                      fontSize: 28,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.mood.hint,
                  style: GoogleFonts.jost(
                    color: _txtColor.withOpacity(0.5),
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ),
            Expanded(
              child: widget.mood.isNoMood
                  ? _NoMoodActivities(txtColor: _txtColor)
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      itemCount: widget.mood.places.length,
                      itemBuilder: (_, i) {
                        final place = widget.mood.places[i];
                        final isFaved =
                            globalFavourites.any((f) => f['name'] == place.name);
                        return _PlaceCard(
                          place: place,
                          isFaved: isFaved,
                          onFavTap: () => _toggleFav(place),
                          onMapTap: place.mapsUrl.isNotEmpty
                              ? () => _openMap(place.mapsUrl)
                              : null,
                          txtColor: _txtColor,
                          bgColor: _bgColor,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── FAVOURITES SHEET ──
class _FavouritesSheet extends StatefulWidget {
  final Color txtColor;
  final Color bgColor;
  final Function(String) onRemove;

  const _FavouritesSheet({
    required this.txtColor,
    required this.bgColor,
    required this.onRemove,
  });

  @override
  State<_FavouritesSheet> createState() => _FavouritesSheetState();
}

class _FavouritesSheetState extends State<_FavouritesSheet> {
  Future<void> _openMap(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.txtColor;
    final bg = widget.bgColor;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: c.withOpacity(0.14), width: 0.5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: c.withOpacity(0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Saved Places',
              style: GoogleFonts.cormorantGaramond(
                  color: c, fontSize: 22, fontWeight: FontWeight.w300)),
          const SizedBox(height: 16),
          globalFavourites.isEmpty
              ? Center(
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      Text('♡',
                          style: TextStyle(
                              color: c.withOpacity(0.3), fontSize: 32)),
                      const SizedBox(height: 8),
                      Text(
                        'No saved places yet.\nTap the heart on any place to save it here.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.jost(
                            color: c.withOpacity(0.45),
                            fontSize: 12,
                            height: 1.6),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: globalFavourites.length,
                  itemBuilder: (_, i) {
                    final f = globalFavourites[i];
                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                            bottom: BorderSide(
                                color: c.withOpacity(0.1), width: 0.5)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(f['name']!,
                                    style: GoogleFonts.cormorantGaramond(
                                        color: c, fontSize: 16)),
                                Text('${f['meta']} · ${f['mood']}',
                                    style: GoogleFonts.jost(
                                        color: c.withOpacity(0.45),
                                        fontSize: 11)),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => _openMap(f['mapsUrl'] ?? ''),
                                child: const Text('📍',
                                    style: TextStyle(fontSize: 18)),
                              ),
                              const SizedBox(width: 12),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    widget.onRemove(f['name']!);
                                    globalFavourites.removeWhere(
                                        (fav) => fav['name'] == f['name']);
                                  });
                                },
                                child: Text('✕',
                                    style: TextStyle(
                                        color: c.withOpacity(0.4),
                                        fontSize: 16)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }
}

// ── SHARE SHEET ──
class _ShareSheet extends StatefulWidget {
  final MoodData mood;
  final Color txtColor;
  final Color bgColor;

  const _ShareSheet({
    required this.mood,
    required this.txtColor,
    required this.bgColor,
  });

  @override
  State<_ShareSheet> createState() => _ShareSheetState();
}

class _ShareSheetState extends State<_ShareSheet> {
  File? _pickedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _pickedImage = File(picked.path));
    }
  }

  Future<void> _share() async {
    final mood = widget.mood;
    final outfit = mood.outfits.isNotEmpty ? mood.outfits[0] : null;
    final topPlaces = mood.places.where((p) => p.isBest).take(3).toList();

    final shareText =
        '✨ My mood today: ${mood.emoji} ${mood.mood}\n'
        '${outfit != null ? '👗 Wearing: ${outfit.title}\n' : ''}'
        '${topPlaces.isNotEmpty ? '📍 Heading to: ${topPlaces.map((p) => p.name).join(', ')}\n' : ''}'
        '— via Veloura, your Bangalore mood companion';

    if (_pickedImage != null) {
      await Share.shareXFiles(
        [XFile(_pickedImage!.path)],
        text: shareText,
        subject: 'My Veloura Vibe',
      );
    } else {
      await Share.share(shareText, subject: 'My Veloura Vibe');
    }
  }

  String _formatDate() {
    final now = DateTime.now();
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.txtColor;
    final bg = widget.bgColor;
    final mood = widget.mood;
    final outfit = mood.outfits.isNotEmpty ? mood.outfits[0] : null;
    final topPlaces = mood.places.where((p) => p.isBest).take(3).toList();

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: c.withOpacity(0.14), width: 0.5),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: c.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Share your vibe',
                style: GoogleFonts.cormorantGaramond(
                    color: c, fontSize: 22, fontWeight: FontWeight.w300)),
            const SizedBox(height: 16),

            // Share card preview
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: c.withOpacity(0.2), width: 0.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Veloura',
                      style: GoogleFonts.cormorantGaramond(
                          color: c.withOpacity(0.6),
                          fontSize: 14,
                          letterSpacing: 4)),
                  const SizedBox(height: 8),
                  Text('${mood.emoji} ${mood.mood}',
                      style: GoogleFonts.cormorantGaramond(
                          color: c,
                          fontSize: 28,
                          fontWeight: FontWeight.w300)),
                  if (outfit != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      '${outfit.title} — ${outfit.description.substring(0, outfit.description.length.clamp(0, 80))}…',
                      style: GoogleFonts.jost(
                          color: c.withOpacity(0.65),
                          fontSize: 11,
                          height: 1.5),
                    ),
                  ],
                  if (topPlaces.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: topPlaces
                          .map((p) => Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(
                                      color: c.withOpacity(0.25),
                                      width: 0.5),
                                ),
                                child: Text(p.name,
                                    style: GoogleFonts.jost(
                                        color: c,
                                        fontSize: 9,
                                        letterSpacing: 1)),
                              ))
                          .toList(),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_formatDate(),
                          style: GoogleFonts.jost(
                              color: c.withOpacity(0.35),
                              fontSize: 10,
                              letterSpacing: 1)),
                      Text('veloura.app',
                          style: GoogleFonts.cormorantGaramond(
                              color: c.withOpacity(0.35),
                              fontSize: 11,
                              letterSpacing: 2)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Photo picker
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: c.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: c.withOpacity(0.2),
                      width: 0.5,
                      style: BorderStyle.solid),
                ),
                child: _pickedImage != null
                    ? Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              _pickedImage!,
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text('Tap to change photo',
                              style: GoogleFonts.jost(
                                  color: c.withOpacity(0.4),
                                  fontSize: 10,
                                  letterSpacing: 1.5)),
                        ],
                      )
                    : Column(
                        children: [
                          Text('📸',
                              style: const TextStyle(fontSize: 32)),
                          const SizedBox(height: 8),
                          Text('Add your outfit photo',
                              style: GoogleFonts.cormorantGaramond(
                                  color: c, fontSize: 16)),
                          const SizedBox(height: 4),
                          Text(
                            'TAP TO UPLOAD FROM GALLERY',
                            style: GoogleFonts.jost(
                                color: c.withOpacity(0.4),
                                fontSize: 9,
                                letterSpacing: 2),
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 16),

            // Share button
            GestureDetector(
              onTap: _share,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: c.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(50),
                  border:
                      Border.all(color: c.withOpacity(0.3), width: 0.5),
                ),
                child: Center(
                  child: Text(
                    _pickedImage != null
                        ? '↗ Share with photo'
                        : '↗ Share vibe',
                    style: GoogleFonts.jost(
                        color: c, fontSize: 11, letterSpacing: 2),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── PLACE CARD ──
class _PlaceCard extends StatelessWidget {
  final Place place;
  final bool isFaved;
  final VoidCallback onFavTap;
  final VoidCallback? onMapTap;
  final Color txtColor;
  final Color bgColor;

  const _PlaceCard({
    required this.place,
    required this.isFaved,
    required this.onFavTap,
    required this.onMapTap,
    required this.txtColor,
    required this.bgColor,
  });

  Widget _stars(double? rating) {
    if (rating == null) {
      return Text('NEW',
          style: TextStyle(
              color: txtColor.withOpacity(0.4), fontSize: 10));
    }
    final full = rating.floor();
    return Row(
      children: [
        ...List.generate(
            5,
            (i) => Text('★',
                style: TextStyle(
                    color: i < full
                        ? txtColor
                        : txtColor.withOpacity(0.25),
                    fontSize: 11))),
        const SizedBox(width: 4),
        Text(rating.toString(),
            style: TextStyle(
                color: txtColor.withOpacity(0.55), fontSize: 10)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(14),
        border:
            Border.all(color: txtColor.withOpacity(0.17), width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (place.isBest)
                      Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: txtColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Text('⭐ ${place.bestLabel}',
                            style: GoogleFonts.jost(
                                color: txtColor,
                                fontSize: 9,
                                letterSpacing: 1.5)),
                      ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: txtColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                            color: txtColor.withOpacity(0.17),
                            width: 0.5),
                      ),
                      child: Text(place.type.toUpperCase(),
                          style: GoogleFonts.jost(
                              color: txtColor,
                              fontSize: 8,
                              letterSpacing: 1.5)),
                    ),
                    const SizedBox(height: 6),
                    Text(place.name,
                        style: GoogleFonts.cormorantGaramond(
                            color: txtColor,
                            fontSize: 18,
                            height: 1.2)),
                    const SizedBox(height: 2),
                    Text(place.meta,
                        style: GoogleFonts.jost(
                            color: txtColor.withOpacity(0.62),
                            fontSize: 11,
                            height: 1.5)),
                    const SizedBox(height: 6),
                    _stars(place.rating),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: onFavTap,
                    child: Text(
                      isFaved ? '♥' : '♡',
                      style: TextStyle(
                          color:
                              txtColor.withOpacity(isFaved ? 1.0 : 0.4),
                          fontSize: 22),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(place.hours,
                      textAlign: TextAlign.right,
                      style: GoogleFonts.jost(
                          color: txtColor.withOpacity(0.45),
                          fontSize: 10,
                          height: 1.4)),
                  if (place.reviews.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text('${place.reviews} reviews',
                        style: GoogleFonts.jost(
                            color: txtColor.withOpacity(0.32),
                            fontSize: 9)),
                  ],
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: txtColor.withOpacity(0.06),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: txtColor.withOpacity(0.12), width: 0.5),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('🕊️ QUIET HOURS',
                          style: GoogleFonts.jost(
                              color: txtColor.withOpacity(0.45),
                              fontSize: 8,
                              letterSpacing: 1.5)),
                      const SizedBox(height: 2),
                      Text(place.quietHours,
                          style: GoogleFonts.cormorantGaramond(
                              color: txtColor, fontSize: 14)),
                    ],
                  ),
                ),
                Container(
                    width: 0.5,
                    height: 30,
                    color: txtColor.withOpacity(0.15)),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('🔥 PEAK HOURS',
                            style: GoogleFonts.jost(
                                color: txtColor.withOpacity(0.45),
                                fontSize: 8,
                                letterSpacing: 1.5)),
                        const SizedBox(height: 2),
                        Text(place.peakHours,
                            style: GoogleFonts.cormorantGaramond(
                                color: txtColor, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (onMapTap != null) ...[
            const SizedBox(height: 10),
            GestureDetector(
              onTap: onMapTap,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: txtColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(
                      color: txtColor.withOpacity(0.2), width: 0.5),
                ),
                child: Text('📍 Open in Maps',
                    style: GoogleFonts.jost(
                        color: txtColor,
                        fontSize: 10,
                        letterSpacing: 1.5)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── NO MOOD ACTIVITIES ──
class _NoMoodActivities extends StatelessWidget {
  final Color txtColor;
  const _NoMoodActivities({required this.txtColor});

  @override
  Widget build(BuildContext context) {
    final activities = [
      {'icon': '🧘', 'name': 'Meditation', 'desc': 'Breathe & unwind'},
      {'icon': '🌀', 'name': 'Yoga', 'desc': '4 calming poses'},
      {'icon': '🚶', 'name': 'Walking', 'desc': 'Set your timer'},
      {'icon': '📓', 'name': 'Journaling', 'desc': 'Reflect & affirm'},
    ];

    return GridView.count(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: activities.map((a) {
        return GestureDetector(
          onTap: () {
            if (a['name'] == 'Meditation') {
              showDialog(
                  context: context,
                  builder: (_) =>
                      _MeditationDialog(txtColor: txtColor));
            } else if (a['name'] == 'Yoga') {
              showDialog(
                  context: context,
                  builder: (_) => _YogaDialog(txtColor: txtColor));
            } else if (a['name'] == 'Walking') {
              showDialog(
                  context: context,
                  builder: (_) => _WalkDialog(txtColor: txtColor));
            } else if (a['name'] == 'Journaling') {
              showDialog(
                  context: context,
                  builder: (_) =>
                      _JournalDialog(txtColor: txtColor));
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: txtColor.withOpacity(0.17), width: 0.5),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(a['icon']!, style: const TextStyle(fontSize: 32)),
                const SizedBox(height: 8),
                Text(a['name']!,
                    style: GoogleFonts.cormorantGaramond(
                        color: txtColor, fontSize: 18)),
                const SizedBox(height: 2),
                Text(a['desc']!.toUpperCase(),
                    style: GoogleFonts.jost(
                        color: txtColor.withOpacity(0.4),
                        fontSize: 8,
                        letterSpacing: 1.5)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ── MEDITATION DIALOG ──
class _MeditationDialog extends StatefulWidget {
  final Color txtColor;
  const _MeditationDialog({required this.txtColor});

  @override
  State<_MeditationDialog> createState() => _MeditationDialogState();
}

class _MeditationDialogState extends State<_MeditationDialog>
    with SingleTickerProviderStateMixin {
  final List<Map<String, dynamic>> _phases = [
    {'name': 'inhale', 'label': 'Inhale slowly', 'dur': 4},
    {'name': 'hold', 'label': 'Hold...', 'dur': 4},
    {'name': 'exhale', 'label': 'Exhale gently', 'dur': 6},
    {'name': 'rest', 'label': 'Pause...', 'dur': 2},
  ];
  int _phaseIdx = 0;
  int _count = 4;
  bool _running = false;
  late Ticker _ticker;
  Duration _elapsed = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
  }

  void _onTick(Duration elapsed) {
    final diff = elapsed - _elapsed;
    if (diff >= const Duration(seconds: 1)) {
      _elapsed = elapsed;
      setState(() {
        if (_count <= 1) {
          _phaseIdx = (_phaseIdx + 1) % _phases.length;
          _count = _phases[_phaseIdx]['dur'];
        } else {
          _count--;
        }
      });
    }
  }

  void _toggle() {
    setState(() {
      if (_running) {
        _ticker.stop();
        _running = false;
      } else {
        _elapsed = Duration.zero;
        _ticker.start();
        _running = true;
      }
    });
  }

  void _stop() {
    _ticker.stop();
    setState(() {
      _running = false;
      _phaseIdx = 0;
      _count = 4;
    });
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final phase = _phases[_phaseIdx];
    final isInhale = phase['name'] == 'inhale';
    final c = widget.txtColor;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: const Color(0xFFF2EEE8),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: c.withOpacity(0.14), width: 0.5),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Breathe with me',
                style: GoogleFonts.cormorantGaramond(
                    color: c,
                    fontSize: 22,
                    fontWeight: FontWeight.w300)),
            const SizedBox(height: 24),
            AnimatedContainer(
              duration: Duration(seconds: isInhale ? 4 : 6),
              curve: Curves.easeInOut,
              width: isInhale ? 140 : 100,
              height: isInhale ? 140 : 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: c.withOpacity(0.4), width: 2),
              ),
              child: Center(
                child: Container(
                  width: isInhale ? 85 : 60,
                  height: isInhale ? 85 : 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: c.withOpacity(0.08),
                  ),
                  child: Center(
                    child: Text(phase['name'],
                        style: GoogleFonts.jost(
                            color: c.withOpacity(0.5),
                            fontSize: 9,
                            letterSpacing: 1.5)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('$_count',
                style: GoogleFonts.cormorantGaramond(
                    color: c, fontSize: 52, fontWeight: FontWeight.w300)),
            Text(phase['label'],
                style: GoogleFonts.jost(
                    color: c.withOpacity(0.55),
                    fontSize: 11,
                    letterSpacing: 3)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _dialogBtn(
                    _running ? 'Pause' : (_count < 4 ? 'Resume' : 'Start'),
                    _toggle,
                    c),
                if (_running) ...[
                  const SizedBox(width: 10),
                  _dialogBtn('Stop', _stop, c),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Text('Nature sounds play while active',
                style: GoogleFonts.jost(
                    color: c.withOpacity(0.3),
                    fontSize: 9,
                    letterSpacing: 1.5)),
          ],
        ),
      ),
    );
  }
}

// ── YOGA DIALOG ──
class _YogaDialog extends StatelessWidget {
  final Color txtColor;
  const _YogaDialog({required this.txtColor});

  @override
  Widget build(BuildContext context) {
    final c = txtColor;
    final poses = [
      {'icon': '🧘', 'name': "Child's Pose", 'desc': 'Kneel, fold forward, arms extended. Releases lower back & hips.'},
      {'icon': '🌿', 'name': 'Cat-Cow Stretch', 'desc': 'On all fours, arch & round your back slowly with each breath.'},
      {'icon': '🕊️', 'name': 'Legs Up the Wall', 'desc': 'Lie on back, legs up. Soothes tired legs & calms the mind.'},
      {'icon': '🌙', 'name': 'Supine Twist', 'desc': 'Lie on back, draw knee across. Gently releases the spine.'},
    ];

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFFF2EEE8),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: c.withOpacity(0.14), width: 0.5),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('4 Calming Poses',
                style: GoogleFonts.cormorantGaramond(
                    color: c, fontSize: 22, fontWeight: FontWeight.w300)),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.1,
              physics: const NeverScrollableScrollPhysics(),
              children: poses.map((p) {
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: c.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: c.withOpacity(0.14), width: 0.5),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(p['icon']!,
                          style: const TextStyle(fontSize: 28)),
                      const SizedBox(height: 4),
                      Text(p['name']!,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.cormorantGaramond(
                              color: c, fontSize: 13)),
                      const SizedBox(height: 2),
                      Text(p['desc']!,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.jost(
                              color: c.withOpacity(0.5),
                              fontSize: 8,
                              height: 1.4)),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Text('Hold each pose for 5–10 breaths',
                style: GoogleFonts.jost(
                    color: c.withOpacity(0.35),
                    fontSize: 9,
                    letterSpacing: 1.5)),
            const SizedBox(height: 12),
            _dialogBtn('Close', () => Navigator.pop(context), c),
          ],
        ),
      ),
    );
  }
}

// ── WALK DIALOG ──
class _WalkDialog extends StatefulWidget {
  final Color txtColor;
  const _WalkDialog({required this.txtColor});

  @override
  State<_WalkDialog> createState() => _WalkDialogState();
}

class _WalkDialogState extends State<_WalkDialog>
    with SingleTickerProviderStateMixin {
  int _minutes = 20;
  int _secsLeft = 1200;
  int _totalSecs = 1200;
  bool _running = false;
  late Ticker _ticker;
  Duration _elapsed = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
  }

  void _onTick(Duration elapsed) {
    final diff = elapsed - _elapsed;
    if (diff >= const Duration(seconds: 1)) {
      _elapsed = elapsed;
      setState(() {
        if (_secsLeft <= 0) {
          _ticker.stop();
          _running = false;
        } else {
          _secsLeft--;
        }
      });
    }
  }

  void _setMinutes(int m) {
    _ticker.stop();
    setState(() {
      _minutes = m;
      _totalSecs = m * 60;
      _secsLeft = m * 60;
      _running = false;
    });
  }

  void _toggle() {
    if (_running) {
      _ticker.stop();
      setState(() => _running = false);
    } else {
      _elapsed = Duration.zero;
      _ticker.start();
      setState(() => _running = true);
    }
  }

  void _stop() {
    _ticker.stop();
    setState(() {
      _running = false;
      _secsLeft = _totalSecs;
    });
  }

  String _fmt(int s) =>
      '${s ~/ 60}'.padLeft(2, '0') + ':' + '${s % 60}'.padLeft(2, '0');

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.txtColor;
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: const Color(0xFFF2EEE8),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: c.withOpacity(0.14), width: 0.5),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Walking Timer',
                style: GoogleFonts.cormorantGaramond(
                    color: c, fontSize: 22, fontWeight: FontWeight.w300)),
            const SizedBox(height: 8),
            Text('SET YOUR WALK DURATION',
                style: GoogleFonts.jost(
                    color: c.withOpacity(0.45), fontSize: 9, letterSpacing: 2)),
            const SizedBox(height: 16),
            Slider(
              value: _minutes.toDouble(),
              min: 5,
              max: 90,
              divisions: 17,
              activeColor: c,
              inactiveColor: c.withOpacity(0.2),
              onChanged: (v) => _setMinutes(v.round()),
            ),
            Text(
              _secsLeft == 0 ? 'Done! 🎉' : _fmt(_secsLeft),
              style: GoogleFonts.cormorantGaramond(
                  color: c, fontSize: 52, fontWeight: FontWeight.w300),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [10, 20, 30, 45].map((m) {
                return GestureDetector(
                  onTap: () => _setMinutes(m),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: _minutes == m
                          ? c.withOpacity(0.15)
                          : c.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                          color: c.withOpacity(0.25), width: 0.5),
                    ),
                    child: Text('$m min',
                        style: GoogleFonts.jost(
                            color: c, fontSize: 10, letterSpacing: 1.5)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _dialogBtn(
                    _running
                        ? 'Pause'
                        : (_secsLeft < _totalSecs ? 'Resume' : 'Start Walk'),
                    _toggle,
                    c),
                if (_running || _secsLeft < _totalSecs) ...[
                  const SizedBox(width: 10),
                  _dialogBtn('Stop', _stop, c),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── JOURNAL DIALOG ──
class _JournalDialog extends StatefulWidget {
  final Color txtColor;
  const _JournalDialog({required this.txtColor});

  @override
  State<_JournalDialog> createState() => _JournalDialogState();
}

class _JournalDialogState extends State<_JournalDialog> {
  final _g1 = TextEditingController();
  final _g2 = TextEditingController();
  final _g3 = TextEditingController();
  final _day = TextEditingController();
  final _a1 = TextEditingController();
  final _a2 = TextEditingController();
  final _a3 = TextEditingController();
  bool _saved = false;

  @override
  void dispose() {
    _g1.dispose(); _g2.dispose(); _g3.dispose();
    _day.dispose();
    _a1.dispose(); _a2.dispose(); _a3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.txtColor;
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFFF2EEE8),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: c.withOpacity(0.14), width: 0.5),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Text("Today's Journal",
                    style: GoogleFonts.cormorantGaramond(
                        color: c,
                        fontSize: 22,
                        fontWeight: FontWeight.w300)),
              ),
              const SizedBox(height: 20),
              _jSection('01 — Gratitude', "3 things you're grateful for", c),
              Row(children: [
                Expanded(child: _jField(_g1, 'Grateful for...', c)),
                const SizedBox(width: 8),
                Expanded(child: _jField(_g2, 'Grateful for...', c)),
                const SizedBox(width: 8),
                Expanded(child: _jField(_g3, 'Grateful for...', c)),
              ]),
              const SizedBox(height: 16),
              _jSection('02 — Reflection', 'How was your day?', c),
              _jField(_day, 'Write freely...', c, maxLines: 4),
              const SizedBox(height: 16),
              _jSection('03 — Affirmations', '3 affirmations for today', c),
              Row(children: [
                Expanded(child: _jField(_a1, 'I am...', c)),
                const SizedBox(width: 8),
                Expanded(child: _jField(_a2, 'I am...', c)),
                const SizedBox(width: 8),
                Expanded(child: _jField(_a3, 'I am...', c)),
              ]),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  setState(() => _saved = true);
                  Future.delayed(const Duration(seconds: 3),
                      () => setState(() => _saved = false));
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: c.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                        color: c.withOpacity(0.25), width: 0.5),
                  ),
                  child: Center(
                    child: Text('Save Entry',
                        style: GoogleFonts.jost(
                            color: c, fontSize: 11, letterSpacing: 2)),
                  ),
                ),
              ),
              if (_saved) ...[
                const SizedBox(height: 8),
                Center(
                  child: Text('✓ Saved beautifully',
                      style: GoogleFonts.jost(
                          color: c.withOpacity(0.5), fontSize: 11)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _jSection(String label, String heading, Color c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: GoogleFonts.jost(
                color: c.withOpacity(0.5), fontSize: 9, letterSpacing: 2)),
        const SizedBox(height: 2),
        Text(heading,
            style:
                GoogleFonts.cormorantGaramond(color: c, fontSize: 15)),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _jField(TextEditingController ctrl, String hint, Color c,
      {int maxLines = 2}) {
    return TextField(
      controller: ctrl,
      maxLines: maxLines,
      style: GoogleFonts.jost(color: c, fontSize: 12),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            GoogleFonts.jost(color: c.withOpacity(0.3), fontSize: 11),
        filled: true,
        fillColor: c.withOpacity(0.05),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
              BorderSide(color: c.withOpacity(0.2), width: 0.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
              BorderSide(color: c.withOpacity(0.2), width: 0.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
              BorderSide(color: c.withOpacity(0.5), width: 0.5),
        ),
      ),
    );
  }
}

// ── SHARED BUTTON ──
Widget _dialogBtn(String label, VoidCallback onTap, Color c) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
      decoration: BoxDecoration(
        color: c.withOpacity(0.08),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: c.withOpacity(0.25), width: 0.5),
      ),
      child: Text(label,
          style: GoogleFonts.jost(
              color: c, fontSize: 10, letterSpacing: 2.5)),
    ),
  );
}