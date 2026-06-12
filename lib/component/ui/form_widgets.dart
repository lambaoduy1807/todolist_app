import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class CustomLabel extends StatelessWidget {
  final String text;
  final bool isRequired;
  final IconData? icon;

  const CustomLabel({
    super.key,
    required this.text,
    this.isRequired = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: 16, color: AppColors.textGray),
          const SizedBox(width: 6),
        ],
        Text(
          text,
          style: const TextStyle(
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
}

class CustomTextField extends StatelessWidget {
  final String hintText;
  final int? maxLines;
  final TextEditingController controller;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.maxLines = 1,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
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
}
