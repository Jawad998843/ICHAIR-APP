import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier{
  bool _isDark = true;
  bool get isDark => _isDark;
  bool get isLight => !_isDark;
  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;
  void toggleTheme(bool isDarkMode){
    _isDark = isDarkMode;
    notifyListeners();
  }
}