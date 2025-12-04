import 'dart:async';
import 'package:flutter/material.dart';

class ThemeStream {
  bool _isDark = false;

  final _controller = StreamController<ThemeMode>.broadcast();

  Stream<ThemeMode> get themeStream => _controller.stream;

  void toggleTheme() {
    _isDark = !_isDark;
    _controller.sink.add(_isDark ? ThemeMode.dark : ThemeMode.light);
  }

  ThemeMode get initialTheme => _isDark ? ThemeMode.dark : ThemeMode.light;

  void dispose() {
    _controller.close();
  }
}
