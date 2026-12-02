import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'theme.dart';
import 'data.dart';
import 'places_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final String userName;
  const HomeScreen(
      {super.key, required this.toggleTheme, required this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _onMoodTap(BuildContext context, MoodData mood) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _OutfitModal(
        mood: mood,
        onSeePlaces: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PlacesScreen(
                mood: mood,
                toggleTheme: widget.toggleTheme,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final txtColor = isDark ? kLilac : kMocha;
    final bgColor = isDark ? kMochaDark : kCream;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 12,
              right: 16,
              child: GestureDetector(
                onTap: widget.toggleTheme,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: txtColor.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                        color: txtColor.withOpacity(0.14), width: 0.5),
                  ),
                  child: Text(isDark ? '☀️' : '🌙',
                      style: const TextStyle(fontSize: 16)),
                ),
              ),
            ),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 24),
                child: Column(
                  children: [
                    Text(
                      'VELOURA',
                      style: GoogleFonts.cormorantGaramond(
                        color: txtColor.withOpacity(0.55),
                        fontSize: 17,
                        letterSpacing: 6,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'good to see you, ${widget.userName.toLowerCase()}',
                      style: GoogleFonts.jost(
                        color: txtColor.withOpacity(0.35),
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      'How is your\nmood today?',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.cormorantGaramond(
                        color: txtColor,
                        fontSize: 36,
                        fontWeight: FontWeight.w300,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'CHOOSE YOUR VIBE',
                      style: GoogleFonts.jost(
                        color: txtColor.withOpacity(0.35),
                        fontSize: 10,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 28),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.3,
                      children: moodData.map((mood) {
                        return _MoodCard(
                          mood: mood,
                          onTap: () => _onMoodTap(context, mood),
                          isDark: isDark,
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodCard extends StatelessWidget {
  final MoodData mood;
  final VoidCallback onTap;
  final bool isDark;

  const _MoodCard({
    required this.mood,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final txtColor = isDark ? kLilac : kMocha;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: txtColor.withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
          border:
              Border.all(color: txtColor.withOpacity(0.14), width: 0.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(mood.emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 8),
            Text(
              mood.heading,
              style: GoogleFonts.cormorantGaramond(
                color: txtColor,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              mood.isNoMood ? 'WELLNESS' : 'PLACES · OUTFITS',
              style: GoogleFonts.jost(
                color: txtColor.withOpacity(0.35),
                fontSize: 8,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OutfitModal extends StatefulWidget {
  final MoodData mood;
  final VoidCallback onSeePlaces;

  const _OutfitModal({required this.mood, required this.onSeePlaces});

  @override
  State<_OutfitModal> createState() => _OutfitModalState();
}

class _OutfitModalState extends State<_OutfitModal> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final txtColor = isDark ? kLilac : kMocha;
    final bgColor = isDark ? kMochaDark : kCream;
    final outfits = widget.mood.outfits;

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: txtColor.withOpacity(0.14), width: 0.5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: txtColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Text(widget.mood.emoji,
                    style: const TextStyle(fontSize: 22)),
                const SizedBox(width: 10),
                Text(
                  'What to wear',
                  style: GoogleFonts.cormorantGaramond(
                    color: txtColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const Spacer(),
                Row(
                  children: List.generate(outfits.length, (i) {
                    return GestureDetector(
                      onTap: () {
                        _pageController.animateToPage(i,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.only(left: 4),
                        width: _currentIndex == i ? 14 : 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: txtColor.withOpacity(
                              _currentIndex == i ? 0.8 : 0.25),
                          borderRadius: BorderRadius.circular(3),
                          border: Border.all(
                              color: txtColor.withOpacity(0.3),
                              width: 0.5),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 380,
            child: PageView.builder(
              controller: _pageController,
              itemCount: outfits.length,
              onPageChanged: (i) =>
                  setState(() => _currentIndex = i),
              itemBuilder: (_, i) {
                final outfit = outfits[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Images row
                      if (outfit.imageUrls.isNotEmpty)
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: outfit.imageUrls.length,
                            itemBuilder: (_, imgIdx) {
                              return Container(
                               margin: EdgeInsets.only(
                                right: imgIdx < outfit.imageUrls.length - 1 ? 10.0 : 0.0),
                                width: 130,
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(12),
                                  border: Border.all(
                                      color:
                                          txtColor.withOpacity(0.12),
                                      width: 0.5),
                                ),
                                child: ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(12),
                                  child: Image.asset(
                                    outfit.imageUrls[imgIdx],
                                    fit: BoxFit.cover,                                                                      
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      const SizedBox(height: 12),
                      Text(
                        outfit.num,
                        style: GoogleFonts.jost(
                          color: txtColor.withOpacity(0.4),
                          fontSize: 9,
                          letterSpacing: 2.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        outfit.title,
                        style: GoogleFonts.cormorantGaramond(
                          color: txtColor,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        outfit.description,
                        style: GoogleFonts.jost(
                          color: txtColor.withOpacity(0.65),
                          fontSize: 11,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      decoration: BoxDecoration(
                        color: txtColor.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                            color: txtColor.withOpacity(0.2), width: 0.5),
                      ),
                      child: Center(
                        child: Text(
                          'CLOSE',
                          style: GoogleFonts.jost(
                            color: txtColor.withOpacity(0.6),
                            fontSize: 10,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: GestureDetector(
                    onTap: widget.onSeePlaces,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      decoration: BoxDecoration(
                        color: txtColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                            color: txtColor.withOpacity(0.3), width: 0.5),
                      ),
                      child: Center(
                        child: Text(
                          widget.mood.isNoMood
                              ? 'WELLNESS ACTIVITIES →'
                              : 'SEE PLACES →',
                          style: GoogleFonts.jost(
                            color: txtColor,
                            fontSize: 10,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}