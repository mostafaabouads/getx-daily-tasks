import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/task.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task, required this.onTap});

  final Task task;
  final VoidCallback onTap;

  bool get _isPriority => task.priority == TaskPriority.high && !task.isDone;

  Color get _cardColor {
    if (task.isDone) return AppTheme.doneGreen;
    if (_isPriority) return AppTheme.priorityPink;
    return Colors.white;
  }

  String get _subtitle {
    if (task.isDone) return 'done';
    if (_isPriority) return 'Priority';
    final hour = task.date.hour;
    if (hour == 0) return '';
    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    return '$hour12 ${hour < 12 ? 'AM' : 'PM'}';
  }

  Color get _subtitleColor {
    if (task.isDone) return AppTheme.doneCheck;
    if (_isPriority) return AppTheme.accentRed;
    return Colors.grey.shade600;
  }

  @override
  Widget build(BuildContext context) {
    final subtitle = _subtitle;
    return Material(
      color: _cardColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              if (task.isDone)
                const Icon(Icons.check_circle,
                    color: AppTheme.doneCheck, size: 26)
              else if (_isPriority)
                const Icon(Icons.circle, color: AppTheme.accentRed, size: 10)
              else
                Icon(Icons.access_time,
                    color: Colors.grey.shade500, size: 24),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      task.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.ink,
                      ),
                    ),
                    if (subtitle.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style:
                            TextStyle(fontSize: 13, color: _subtitleColor),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 16),
              if (task.isDone)
                const Icon(Icons.check, color: AppTheme.doneCheck, size: 26)
              else if (_isPriority)
                const Icon(Icons.edit_outlined,
                    color: AppTheme.accentRed, size: 22)
              else
                Icon(Icons.access_time,
                    color: Colors.grey.shade400, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
