import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import '../core/localization/app_translations.dart';
import '../core/settings/settings_controller.dart';
import '../core/theme/app_theme.dart';
import '../features/tasks/presentation/bindings/today_binding.dart';
import '../features/tasks/presentation/today_view.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();
    return Obx(
      () => GetMaterialApp(
        onGenerateTitle: (_) => 'app_name'.tr,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: settings.themeMode.value,
        initialBinding: TodayBinding(),
        translations: AppTranslations(),
        locale: settings.locale.value,
        fallbackLocale: const Locale('en'),
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const TodayView(),
      ),
    );
  }
}
