import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) {
  final box = Hive.box('settings');
  final isDarkMode = box.get('isDarkMode', defaultValue: false);
  return isDarkMode ? ThemeMode.dark : ThemeMode.light;
});

void toggleTheme(WidgetRef ref) {
  final current = ref.read(themeModeProvider);
  final next = current == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;

  ref.read(themeModeProvider.notifier).state = next;

  Hive.box('settings').put('isDarkMode', next == ThemeMode.dark);
}

IconData getThemeIcon(ThemeMode mode) {
  return mode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode;
}
