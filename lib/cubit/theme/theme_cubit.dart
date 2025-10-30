import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../services/app_storage/app_storage.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static const _themeKey = 'theme_mode';

  ThemeCubit() : super(ThemeMode.light) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final stored = await AppStorage.getItem(_themeKey);
    if (stored == 'dark') {
      emit(ThemeMode.dark);
    } else if (stored == 'light') {
      emit(ThemeMode.light);
    }
  }

  Future<void> toggleTheme() async {
    final newMode =
    state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    emit(newMode);
    await AppStorage.setItem(
        _themeKey, newMode == ThemeMode.dark ? 'dark' : 'light');
  }
}
