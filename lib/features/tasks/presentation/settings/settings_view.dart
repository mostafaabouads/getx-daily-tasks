import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/settings/settings_controller.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_chrome.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Column(
        children: [
          NavyHeader(
            title: 'drawer_settings'.tr,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: Get.back,
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: Obx(
                      () => Icon(
                        settings.isDark ? Icons.light_mode : Icons.dark_mode,
                        color: AppTheme.navy,
                      ),
                    ),
                    title: Text('theme'.tr),
                    subtitle: Obx(
                      () => Text(settings.isDark ? 'dark'.tr : 'light'.tr),
                    ),
                    onTap: settings.toggleTheme,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: const Icon(Icons.language, color: AppTheme.navy),
                    title: Text('language'.tr),
                    subtitle: Obx(
                      () => Text(
                        settings.locale.value.languageCode == 'ar'
                            ? 'arabic'.tr
                            : 'english'.tr,
                      ),
                    ),
                    onTap: settings.toggleLanguage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
