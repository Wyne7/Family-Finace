import 'package:flutter/material.dart';

/// Material 3 theme tuned for readability (larger type) and Myanmar users.
/// Income uses green accents; expense uses red — applied in widgets/charts.
class AppTheme {
  AppTheme._();

  static const Color incomeGreen = Color(0xFF2E7D32);
  static const Color expenseRed = Color(0xFFC62828);

  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF1B5E20),
        brightness: Brightness.light,
      ),
    );
    final text = base.textTheme.copyWith(
      displayLarge: base.textTheme.displayLarge?.copyWith(fontSize: 40),
      displayMedium: base.textTheme.displayMedium?.copyWith(fontSize: 34),
      displaySmall: base.textTheme.displaySmall?.copyWith(fontSize: 28),
      headlineLarge: base.textTheme.headlineLarge?.copyWith(fontSize: 26),
      headlineMedium: base.textTheme.headlineMedium?.copyWith(fontSize: 22),
      headlineSmall: base.textTheme.headlineSmall?.copyWith(fontSize: 20),
      titleLarge: base.textTheme.titleLarge?.copyWith(fontSize: 20),
      titleMedium: base.textTheme.titleMedium?.copyWith(fontSize: 18),
      titleSmall: base.textTheme.titleSmall?.copyWith(fontSize: 16),
      bodyLarge: base.textTheme.bodyLarge?.copyWith(fontSize: 18, height: 1.35),
      bodyMedium: base.textTheme.bodyMedium?.copyWith(fontSize: 16, height: 1.35),
      bodySmall: base.textTheme.bodySmall?.copyWith(fontSize: 14, height: 1.35),
      labelLarge: base.textTheme.labelLarge?.copyWith(fontSize: 16),
    );
    return base.copyWith(
      textTheme: text,
      appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
      ),
      navigationBarTheme: NavigationBarThemeData(
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        height: 72,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          return const IconThemeData(size: 26);
        }),
      ),
    );
  }
}
