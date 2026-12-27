import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:demo/core/settings/settings_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
    const MethodChannel('plugins.flutter.io/path_provider'),
    (call) async => Directory.systemTemp.createTempSync().path,
  );

  tearDown(Get.reset);
  test('toggling the theme persists dark mode', () async {
    final box = GetStorage(
        'theme_test', Directory.systemTemp.createTempSync().path);
    await box.initStorage;
    final controller = Get.put(SettingsController(box));

    expect(controller.themeMode.value, ThemeMode.light);
    controller.toggleTheme();

    expect(box.read('theme_mode'), 'dark');
    Get.reset();
    final reloaded = Get.put(SettingsController(box));
    expect(reloaded.themeMode.value, ThemeMode.dark);
  });

  test('toggling the language persists Arabic', () async {
    final box = GetStorage(
        'language_test', Directory.systemTemp.createTempSync().path);
    await box.initStorage;
    final controller = Get.put(SettingsController(box));

    expect(controller.locale.value.languageCode, 'en');
    controller.toggleLanguage();

    expect(box.read('language_code'), 'ar');
    Get.reset();
    final reloaded = Get.put(SettingsController(box));
    expect(reloaded.locale.value.languageCode, 'ar');
  });
}
