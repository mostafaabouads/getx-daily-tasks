import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:demo/app/app.dart';
import 'package:demo/core/settings/settings_controller.dart';

void main() {
  testWidgets('the app opens in English with left-to-right layout',
      (tester) async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => Directory.systemTemp.createTempSync().path,
    );
    late GetStorage box;
    await tester.runAsync(() async {
      box = GetStorage('app_test', Directory.systemTemp.createTempSync().path);
      await box.initStorage;
    });
    Get.put(SettingsController(box));

    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('today'.tr), findsOneWidget);
    final context = tester.element(find.byType(Scaffold));
    expect(Directionality.of(context), TextDirection.ltr);
  });
}
