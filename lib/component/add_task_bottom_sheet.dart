import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:todolist/theme/app_colors.dart';

import '../bloc/TaskBloc.dart';
import '../event/TaskEvent.dart';

class AddTaskDialog extends StatefulWidget {
  final DateTime now;

  const AddTaskDialog({super.key, required this.now});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState(now: now);
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  _AddTaskDialogState({required this.now});
  final DateTime now;
  final TextEditingController _titleController = TextEditingController();

  late final TextEditingController _dateStartController = TextEditingController(
    text: DateFormat('dd/MM/yyyy').format(now).toString(),
  );
  late final TextEditingController _dateEndController = TextEditingController(
    text: DateFormat('dd/MM/yyyy').format(now).toString(),
  );
  final TextEditingController _noteController = TextEditingController();
  String _priority = 'Trung bình';
  bool _reminder = false;
  bool _repeat = false;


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
                  'Thêm công việc mới',
                  style: TextStyle(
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
            _buildLabel('Tên công việc', isRequired: true),
            const SizedBox(height: 8),
            _buildTextField(
              hintText: 'Nhập tên công việc...',
              controller: _titleController,
            ),
            const SizedBox(height: 20),

            // Due Date (Ngày đến hạn)
            _buildLabel(
              'Ngày bắt đầu',
              isRequired: true,
              icon: Icons.calendar_today_outlined,
            ),
            const SizedBox(height: 8),
            _buildDateField(context, _dateStartController),
            const SizedBox(height: 20),
            _buildLabel(
              'Ngày đến hạn',
              isRequired: true,
              icon: Icons.calendar_today_outlined,
            ),
            const SizedBox(height: 8),
            _buildDateField(context, _dateEndController),
            const SizedBox(height: 20),
            // Priority (Mức độ ưu tiên)
            _buildLabel('Mức độ ưu tiên'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _buildPriorityPill('Cao')),
                const SizedBox(width: 8),
                Expanded(child: _buildPriorityPill('Trung bình')),
                const SizedBox(width: 8),
                Expanded(child: _buildPriorityPill('Thấp')),
              ],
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
                    'Nhắc nhở',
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
                      Icons.repeat,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Lặp lại',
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
            _buildLabel('Ghi chú', icon: Icons.description_outlined),
            const SizedBox(height: 8),
            _buildTextField(
              hintText: 'Thêm ghi chú cho công việc...',
              maxLines: 3,
              controller: _noteController,
            ),
            const SizedBox(height: 32),

            // Submit Button (Nút thêm công việc)
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  context.read<TaskBloc>().add(
                    AddTask(
                      title: _titleController.text,
                      dateStart: DateFormat(
                        'dd/MM/yyyy',
                      ).parse(_dateStartController.text),
                      dateEnd: DateFormat(
                        'dd/MM/yyyy',
                      ).parse(_dateEndController.text),
                      priority: _priority,
                      hasReminder: _reminder,
                      isRepeat: _repeat,
                    ),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Thêm công việc',
                  style: TextStyle(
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

  // Hàm tạo Label
  Widget _buildLabel(String text, {bool isRequired = false, IconData? icon}) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: 16, color: AppColors.textGray),
          const SizedBox(width: 6),
        ],
        Text(
          text,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textGray,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (isRequired)
          const Text(
            ' *',
            style: TextStyle(fontSize: 14, color: AppColors.red),
          ),
      ],
    );
  }

  // Hàm tạo TextField
  Widget _buildTextField({
    required String hintText,
    int maxLines = 1,
    required TextEditingController controller,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: AppColors.grey[400], fontSize: 14),
        filled: true,
        fillColor: AppColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }

  // Hàm tạo Form chọn Ngày
  Widget _buildDateField(
    BuildContext context,
    TextEditingController dateController,
  ) {
    return GestureDetector(
      onTap: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          firstDate: DateTime(2020),
          lastDate: DateTime(2100),
        );

        if (picked != null) {
          setState(() {
            dateController.text = DateFormat('dd/MM/yyyy').format(picked);
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              dateController.text,
              style: TextStyle(fontSize: 14, color: AppColors.textDark),
            ),
            Icon(
              Icons.calendar_today_outlined,
              size: 18,
              color: AppColors.textDark,
            ),
          ],
        ),
      ),
    );
  }

  // Hàm tạo nút Mức độ ưu tiên
  Widget _buildPriorityPill(String level) {
    bool isSelected = _priority == level;
    return GestureDetector(
      onTap: () {
        setState(() => _priority = level);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.transparent : AppColors.background,
          border: isSelected
              ? Border.all(color: AppColors.warning, width: 1.5)
              : Border.all(color: AppColors.transparent, width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          level,
          style: TextStyle(
            color: isSelected ? AppColors.warning : AppColors.textGray,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
