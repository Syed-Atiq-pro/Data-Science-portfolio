import 'package:flutter/material.dart';

abstract final class NanoTheme {
  static const _violet = Color(0xff7067ff);
  static ThemeData light() => _theme(Brightness.light, const Color(0xfff7f7fc), const Color(0xccffffff), const Color(0xff171723));
  static ThemeData dark() => _theme(Brightness.dark, const Color(0xff101018), const Color(0xaa252535), const Color(0xfff8f7ff));
  static ThemeData _theme(Brightness brightness, Color background, Color surface, Color text) => ThemeData(
    brightness: brightness, scaffoldBackgroundColor: background, colorScheme: ColorScheme.fromSeed(seedColor: _violet, brightness: brightness),
    textTheme: Typography.material2021().black.apply(bodyColor: text, displayColor: text),
    cardTheme: CardThemeData(color: surface, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))),
    useMaterial3: true,
  );
}
