import 'package:e_commerce_app/core/cache/shared_prefs_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final SharedPrefsUtils _sharedPrefsUtils;

  static const String _themeKey = 'isDarkMode';

  ThemeCubit(this._sharedPrefsUtils) : super(const ThemeState(ThemeMode.light));

  Future<void> loadTheme() async {
    final isDark = _sharedPrefsUtils.getData(key: _themeKey) as bool? ?? false;

    emit(ThemeState(isDark ? ThemeMode.dark : ThemeMode.light));
  }

  Future<void> toggleTheme() async {
    final newMode = state.isDark ? ThemeMode.light : ThemeMode.dark;

    await _sharedPrefsUtils.saveData(
      key: _themeKey,
      value: newMode == ThemeMode.dark,
    );

    emit(ThemeState(newMode));
  }
}
