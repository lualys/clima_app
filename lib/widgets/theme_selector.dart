import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class ThemeSelector extends StatelessWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return IconButton(
      icon: Icon(isDark ? Icons.wb_sunny_rounded : Icons.nightlight_round),
      tooltip: isDark ? 'Modo claro' : 'Modo escuro',
      onPressed: () => themeProvider.toggleTheme(!isDark),
    );
  }
}
