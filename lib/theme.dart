import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const kMocha = Color(0xFF332202);
const kMochaDark = Color(0xFF1a1101);
const kLilac = Color(0xFFDCC2C4);
const kCream = Color(0xFFF2EEE8);

class VelouraTheme {
  static ThemeData light() {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: kCream,
      colorScheme: const ColorScheme.light(
        primary: kMocha,
        secondary: kLilac,
        surface: kCream,
      ),
      textTheme: GoogleFonts.jostTextTheme().apply(
        bodyColor: kMocha,
        displayColor: kMocha,
      ),
      useMaterial3: true,
    );
  }

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: kMochaDark,
      colorScheme: const ColorScheme.dark(
        primary: kLilac,
        secondary: kMocha,
        surface: kMochaDark,
      ),
      textTheme: GoogleFonts.jostTextTheme().apply(
        bodyColor: kLilac,
        displayColor: kLilac,
      ),
      useMaterial3: true,
    );
  }
}