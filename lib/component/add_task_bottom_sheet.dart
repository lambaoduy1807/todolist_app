import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/task_bloc.dart';
import '../event/task_event.dart';
import '../model/task.dart';
import '../theme/app_colors.dart';
import 'ui/date_picker_field.dart';
import 'ui/form_widgets.dart';
import 'ui/priority_selector.dart';

class AddTaskDialog extends StatefulWidget {
  final DateTime current;
  final Task? taskToEdit;
  const AddTaskDialog({super.key, required this.current, this.taskToEdit});
  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  late final DateTime current = widget.current;
  late final TextEditingController _titleController = TextEditingController(
    text: widget.taskToEdit?.title ?? '',
  );

  late final TextEditingController _dateStartController = TextEditingController(
    text: DateFormat(
      'dd/MM/yyyy',
    ).format(widget.taskToEdit?.dateStart ?? current).toString(),
  );
  late final TextEditingController _dateEndController = TextEditingController(
    text: DateFormat(
      'dd/MM/yyyy',
    ).format(widget.taskToEdit?.dateEnd ?? current).toString(),
  );
  late final TextEditingController _noteController = TextEditingController(
    text: widget.taskToEdit?.note ?? '',
  );
  late String _priority = widget.taskToEdit != null
      ? widget.taskToEdit!.priority
      : 'Trung bình';
  late bool _reminder = widget.taskToEdit?.hasReminder ?? false;
  late bool _repeat = widget.taskToEdit?.isRepeat ?? false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header (Tiêu đề và nút đóng)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.taskToEdit != null
                      ? 'Chỉnh sửa công việc'
                      : 'Thêm công việc mới',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      size: 18,
                      color: AppColors.grey,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Task Name (Tên công việc)
            const CustomLabel(text: 'Tên công việc', isRequired: true),
            const SizedBox(height: 8),
            CustomTextField(
              hintText: 'Nhập tên công việc...',
              controller: _titleController,
            ),
            const SizedBox(height: 20),

            // Due Date (Ngày đến hạn)
            const CustomLabel(
              text: 'Ngày bắt đầu',
              isRequired: true,
              icon: Icons.calendar_today_outlined,
            ),
            const SizedBox(height: 8),
            DatePickerField(controller: _dateStartController),
            const SizedBox(height: 20),
            if (!_repeat) ...[
              const CustomLabel(
                text: 'Ngày đến hạn',
                isRequired: true,
                icon: Icons.calendar_today_outlined,
              ),
              const SizedBox(height: 8),
              DatePickerField(controller: _dateEndController),
              const SizedBox(height: 20),
            ],
            // Priority (Mức độ ưu tiên)
            const CustomLabel(text: 'Mức độ ưu tiên'),
            const SizedBox(height: 8),
            PrioritySelector(
              selectedPriority: _priority,
              onPriorityChanged: (val) => setState(() => _priority = val),
            ),
            const SizedBox(height: 20),

            // Reminder (Nhắc nhở)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.notifications_outlined,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Thông báo',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Switch(
                    value: _reminder,
                    onChanged: (val) {
                      setState(() => _reminder = val);
                    },
                    activeColor: AppColors.white,
                    activeTrackColor: AppColors.primary,
                    inactiveThumbColor: AppColors.white,
                    inactiveTrackColor: AppColors.grey[300],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Repeat (Lặp lại)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.repeat,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Lặp lại mỗi ngày',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Switch(
                    value: _repeat,
                    onChanged: (val) {
                      setState(() => _repeat = val);
                    },
                    activeColor: AppColors.white,
                    activeTrackColor: AppColors.primary,
                    inactiveThumbColor: AppColors.white,
                    inactiveTrackColor: AppColors.grey[300],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Notes (Ghi chú)
            const CustomLabel(
              text: 'Ghi chú',
              icon: Icons.description_outlined,
            ),
            const SizedBox(height: 8),
            CustomTextField(
              hintText: 'Thêm ghi chú cho công việc...',
              maxLines: null,
              controller: _noteController,
            ),
            const SizedBox(height: 32),

            // Submit Button (Nút thêm công việc)
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  final priorityCode = _priority;
                  final taskToEdit = widget.taskToEdit;
                  if (taskToEdit != null) {
                    context.read<TaskBloc>().add(
                      EditTask(
                        id: taskToEdit.id,
                        title: _titleController.text,
                        note: _noteController.text,
                        dateStart: DateFormat(
                          'dd/MM/yyyy',
                        ).parse(_dateStartController.text),
                        dateEnd: DateFormat(
                          'dd/MM/yyyy',
                        ).parse(_dateEndController.text),
                        priority: priorityCode,
                        hasReminder: _reminder,
                        isRepeat: _repeat,
                      ),
                    );
                  } else {
                    context.read<TaskBloc>().add(
                      AddTask(
                        title: _titleController.text,
                        note: _noteController.text,
                        dateStart: DateFormat(
                          'dd/MM/yyyy',
                        ).parse(_dateStartController.text),
                        dateEnd: DateFormat(
                          'dd/MM/yyyy',
                        ).parse(_dateEndController.text),
                        priority: priorityCode,
                        hasReminder: _reminder,
                        isRepeat: _repeat,
                      ),
                    );
                  }
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  widget.taskToEdit != null
                      ? 'Cập nhật công việc'
                      : 'Thêm công việc',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16), // Bottom padding
          ],
        ),
      ),
    );
  }
}
