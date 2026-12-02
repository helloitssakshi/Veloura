import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme.dart';
import 'home_screen.dart';

class NameScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  const NameScreen({super.key, required this.toggleTheme});

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen>
    with SingleTickerProviderStateMixin {
  final _nameController = TextEditingController();
  String _error = '';
  late AnimationController _controller;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _continue() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _error = "Tell us your name, we'd love to know");
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(
          toggleTheme: widget.toggleTheme,
          userName: name,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kMocha,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeIn,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 400),
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: kLilac.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: kLilac.withOpacity(0.14), width: 0.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'VELOURA',
                      style: GoogleFonts.cormorantGaramond(
                        color: kLilac.withOpacity(0.6),
                        fontSize: 14,
                        letterSpacing: 5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'One last thing',
                      style: GoogleFonts.cormorantGaramond(
                        color: kLilac,
                        fontSize: 32,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'HOW DO WE CALL YOU?',
                      style: GoogleFonts.jost(
                        color: kLilac.withOpacity(0.38),
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'e.g. Aria, Zara, Meera…',
                      style: GoogleFonts.jost(
                        color: kLilac.withOpacity(0.25),
                        fontSize: 11,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 28),
                    TextField(
                      controller: _nameController,
                      style: GoogleFonts.jost(
                          color: kLilac, fontSize: 15),
                      textCapitalization: TextCapitalization.words,
                      onSubmitted: (_) => _continue(),
                      decoration: InputDecoration(
                        hintText: 'Your name...',
                        hintStyle: GoogleFonts.jost(
                            color: kLilac.withOpacity(0.25),
                            fontSize: 13),
                        filled: true,
                        fillColor: kLilac.withOpacity(0.07),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                              color: kLilac.withOpacity(0.2),
                              width: 0.5),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                              color: kLilac.withOpacity(0.2),
                              width: 0.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                              color: kLilac.withOpacity(0.55),
                              width: 0.5),
                        ),
                      ),
                    ),
                    if (_error.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Text(
                        _error,
                        style: GoogleFonts.jost(
                          color: Colors.red.withOpacity(0.75),
                          fontSize: 11,
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    GestureDetector(
                      onTap: _continue,
                      child: Container(
                        width: double.infinity,
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          color: kLilac.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                              color: kLilac.withOpacity(0.3),
                              width: 0.5),
                        ),
                        child: Center(
                          child: Text(
                            'ENTER VELOURA',
                            style: GoogleFonts.jost(
                              color: kLilac,
                              fontSize: 11,
                              letterSpacing: 3.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}