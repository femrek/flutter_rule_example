import 'package:material_ui/material_ui.dart';

/// Application light and dark Material 3 theme definitions.
abstract final class AppTheme {
  static const Color _seedColor = Color(0xFF1E5AA8);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.dark,
    ),
  );
}
