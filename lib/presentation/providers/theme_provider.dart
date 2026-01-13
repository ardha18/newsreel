import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  // Default mulai dengan Light Mode
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  // Fungsi ganti tema
  void toggleTheme(bool isOn) {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners(); // Kabari seluruh aplikasi untuk ganti warna
  }
}
