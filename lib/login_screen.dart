import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme.dart';
import 'name_screen.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  const LoginScreen({super.key, required this.toggleTheme});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  String _error = '';

  void _login() {
    if (_emailController.text.isEmpty || _passController.text.isEmpty) {
      setState(() => _error = 'Please fill in all fields');
      return;
    }
    if (!_emailController.text.contains('@')) {
      setState(() => _error = 'Please enter a valid email');
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => NameScreen(toggleTheme: widget.toggleTheme),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: kMocha,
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
                    color: Colors.white.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.15), width: 0.5),
                  ),
                  child: Text(isDark ? '☀️' : '🌙',
                      style: const TextStyle(fontSize: 16)),
                ),
              ),
            ),
            Center(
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          'VELOURA',
                          style: GoogleFonts.cormorantGaramond(
                            color: kLilac.withOpacity(0.6),
                            fontSize: 14,
                            letterSpacing: 5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Center(
                        child: Text(
                          'Hello, lovely',
                          style: GoogleFonts.cormorantGaramond(
                            color: kLilac,
                            fontSize: 32,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Center(
                        child: Text(
                          'SIGN IN TO CONTINUE',
                          style: GoogleFonts.jost(
                            color: kLilac.withOpacity(0.38),
                            fontSize: 10,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        'EMAIL',
                        style: GoogleFonts.jost(
                          color: kLilac.withOpacity(0.5),
                          fontSize: 10,
                          letterSpacing: 2.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _emailController,
                        style: GoogleFonts.jost(
                            color: kLilac, fontSize: 15),
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'you@example.com',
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
                      const SizedBox(height: 16),
                      Text(
                        'PASSWORD',
                        style: GoogleFonts.jost(
                          color: kLilac.withOpacity(0.5),
                          fontSize: 10,
                          letterSpacing: 2.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _passController,
                        obscureText: true,
                        style: GoogleFonts.jost(
                            color: kLilac, fontSize: 15),
                        decoration: InputDecoration(
                          hintText: '••••••••',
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
                        Center(
                          child: Text(
                            _error,
                            style: GoogleFonts.jost(
                              color: Colors.red.withOpacity(0.75),
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      GestureDetector(
                        onTap: _login,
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
                              'SIGN IN',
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
          ],
        ),
      ),
    );
  }
}