import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../theme/app_colors.dart';

class DatePickerField extends StatefulWidget {
  final TextEditingController controller;

  const DatePickerField({
    super.key,
    required this.controller,
  });

  @override
  State<DatePickerField> createState() => _DatePickerFieldState();
}

class _DatePickerFieldState extends State<DatePickerField> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          firstDate: DateTime(2020),
          lastDate: DateTime(2100),
          initialDate: _getInitialDate(),
        );

        if (picked != null) {
          setState(() {
            widget.controller.text = DateFormat('dd/MM/yyyy').format(picked);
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
              widget.controller.text,
              style: const TextStyle(fontSize: 14, color: AppColors.textDark),
            ),
            const Icon(
              Icons.calendar_today_outlined,
              size: 18,
              color: AppColors.textDark,
            ),
          ],
        ),
      ),
    );
  }

  DateTime _getInitialDate() {
    try {
      return DateFormat('dd/MM/yyyy').parse(widget.controller.text);
    } catch (e) {
      return DateTime.now();
    }
  }
}
