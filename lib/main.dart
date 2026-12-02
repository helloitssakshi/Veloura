import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';
import 'splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const VelouraApp());
}

class VelouraApp extends StatefulWidget {
  const VelouraApp({super.key});

  @override
  State<VelouraApp> createState() => _VelouraAppState();
}

class _VelouraAppState extends State<VelouraApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Veloura',
      debugShowCheckedModeBanner: false,
      theme: VelouraTheme.light(),
      darkTheme: VelouraTheme.dark(),
      themeMode: _themeMode,
      home: SplashScreen(toggleTheme: toggleTheme),
    );
  }
}