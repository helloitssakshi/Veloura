import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  const SplashScreen({super.key, required this.toggleTheme});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: kMocha,
      body: SafeArea(
        child: Stack(
          children: [
            // Theme toggle
            Positioned(
              top: 12,
              right: 16,
              child: GestureDetector(
                onTap: widget.toggleTheme,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.15), width: 0.5),
                  ),
                  child: Text(isDark ? '☀️' : '🌙', style: const TextStyle(fontSize: 16)),
                ),
              ),
            ),
            // Center content
            Center(
              child: FadeTransition(
                opacity: _fadeIn,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'MOOD',
                      style: GoogleFonts.jost(
                        color: kLilac.withOpacity(0.4),
                        fontSize: 11,
                        letterSpacing: 5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Veloura',
                      style: GoogleFonts.cormorantGaramond(
                        color: kLilac,
                        fontSize: 72,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 10,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'LIFESTYLE · PLACES · YOU',
                      style: GoogleFonts.jost(
                        color: kLilac.withOpacity(0.22),
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: 48,
                      height: 0.5,
                      color: kLilac.withOpacity(0.2),
                    ),
                    const SizedBox(height: 24),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LoginScreen(
                                toggleTheme: widget.toggleTheme),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 14),
                        decoration: BoxDecoration(
                          color: kLilac.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                              color: kLilac.withOpacity(0.32), width: 0.5),
                        ),
                        child: Text(
                          'TAP TO CONTINUE',
                          style: GoogleFonts.jost(
                            color: kLilac,
                            fontSize: 11,
                            letterSpacing: 4,
                          ),
                        ),
                      ),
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