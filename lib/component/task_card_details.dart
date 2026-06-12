import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../model/task.dart';
import '../theme/app_colors.dart';

class TaskCardDetails extends StatelessWidget {
  final Task task;

  const TaskCardDetails({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (task.note.isNotEmpty) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              task.note,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textDark,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        Row(
          children: [
            const SizedBox(width: 8),
            Text(
              'Ngày bắt đầu: ${DateFormat('dd/MM/yyyy').format(task.dateStart)}',
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        Row(
          children: [
            const SizedBox(width: 8),
            Text(
              'Ngày kết thúc: ${DateFormat('dd/MM/yyyy').format(task.dateEnd)}',
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
