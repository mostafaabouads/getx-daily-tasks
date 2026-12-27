import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_chrome.dart';
import '../all_tasks_view.dart';
import '../bindings/all_tasks_binding.dart';
import '../bindings/today_binding.dart';
import '../settings/settings_view.dart';
import '../today_view.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width,
      backgroundColor: Colors.white,
      child: Column(
        children: [
          NavyHeader(
            title: 'menu'.tr,
            trailing: IconButton(
              icon: const Icon(Icons.chevron_left, color: Colors.white),
              onPressed: Get.back,
            ),
          ),
          const SizedBox(height: 16),
          _DrawerItem(
            icon: Icons.home_outlined,
            label: 'home'.tr,
            onTap: () => Get.off(
              () => const TodayView(),
              binding: TodayBinding(),
            ),
          ),
          _DrawerItem(
            icon: Icons.calendar_month_outlined,
            label: 'calendar'.tr,
            onTap: () => Get.off(
              () => const AllTasksView(),
              binding: AllTasksBinding(),
            ),
          ),
          _DrawerItem(
            icon: Icons.folder_outlined,
            label: 'projects'.tr,
            onTap: () {
              Get.back();
              Get.snackbar('projects'.tr, 'coming_soon'.tr);
            },
          ),
          _DrawerItem(
            icon: Icons.settings_outlined,
            label: 'drawer_settings'.tr,
            onTap: () {
              Get.back();
              Get.to(() => const SettingsView());
            },
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 16, color: AppTheme.ink),
            ),
            const SizedBox(width: 12),
            Icon(icon, color: AppTheme.ink, size: 22),
          ],
        ),
      ),
    );
  }
}
