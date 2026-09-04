import 'package:flutter/material.dart';
import '../core/theme/nano_theme.dart';
import '../features/home/home_screen.dart';

class NanoApp extends StatefulWidget { const NanoApp({super.key}); @override State<NanoApp> createState() => _NanoAppState(); }
class _NanoAppState extends State<NanoApp> { ThemeMode mode = ThemeMode.system; @override Widget build(BuildContext context) => MaterialApp(title: 'Nano Habits', theme: NanoTheme.light(), darkTheme: NanoTheme.dark(), themeMode: mode, home: HomeScreen(onThemeChanged: (value) => setState(() => mode = value))); }
