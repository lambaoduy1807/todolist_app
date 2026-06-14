import '../bloc/task_bloc.dart';
import '../event/task_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/task.dart';
import '../theme/app_colors.dart';
import 'add_task_bottom_sheet.dart';

class TaskCardActions extends StatelessWidget {
  final Task task;

  const TaskCardActions({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AddTaskDialog(
                  current: task.dateStart,
                  taskToEdit: task,
                ),
              );
            },
            icon: const Icon(Icons.edit_outlined,
                size: 18, color: AppColors.primary),
            label: const Text(
              'Chỉnh sửa',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            style: TextButton.styleFrom(
              backgroundColor: AppColors.primaryLightSelected,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TextButton.icon(
            onPressed: () {
             context.read<TaskBloc>().add(DeleteTask(task.id));
            },
            icon: const Icon(Icons.delete_outline,
                size: 18, color: AppColors.error),
            label: const Text(
              'Xóa',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.error,
              ),
            ),
            style: TextButton.styleFrom(
              backgroundColor: AppColors.errorLight,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
