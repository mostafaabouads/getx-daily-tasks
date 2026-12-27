import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  SettingsController(this._box);

  final GetStorage _box;

  static const _themeKey = 'theme_mode';
  static const _languageKey = 'language_code';

  final themeMode = ThemeMode.light.obs;
  final locale = const Locale('en').obs;

  bool get isDark => themeMode.value == ThemeMode.dark;

  @override
  void onInit() {
    super.onInit();
    themeMode.value =
        _box.read(_themeKey) == 'dark' ? ThemeMode.dark : ThemeMode.light;
    locale.value = Locale(_box.read(_languageKey) ?? 'en');
  }

  void toggleTheme() {
    themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark;
    _box.write(_themeKey, isDark ? 'dark' : 'light');
  }

  void toggleLanguage() {
    locale.value = locale.value.languageCode == 'ar'
        ? const Locale('en')
        : const Locale('ar');
    _box.write(_languageKey, locale.value.languageCode);
  }
}
