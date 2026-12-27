import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class NavyHeader extends StatelessWidget {
  const NavyHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.bottom,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppTheme.navy,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        right: 20,
        left: 20,
        bottom: 24,
      ),
      child: Column(
        children: [
          Row(
            children: [
              leading ?? const SizedBox(width: 40),
              const Spacer(),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              if (subtitle == null) const Spacer(),
              trailing ?? const SizedBox(width: 40),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (bottom != null) ...[const SizedBox(height: 16), bottom!],
        ],
      ),
    );
  }
}

class TealBand extends StatelessWidget {
  const TealBand({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 16 + MediaQuery.of(context).padding.bottom,
      color: AppTheme.teal,
    );
  }
}

class DatePill extends StatelessWidget {
  const DatePill({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.calendar_today_outlined,
              color: AppTheme.navy, size: 18),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              color: AppTheme.navy,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          const SizedBox(width: 12),
          const Icon(Icons.chevron_left, color: AppTheme.navy),
        ],
      ),
    );
  }
}
