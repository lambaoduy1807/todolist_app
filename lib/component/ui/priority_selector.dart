import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

class PrioritySelector extends StatelessWidget {
  final String selectedPriority;
  final ValueChanged<String> onPriorityChanged;

  const PrioritySelector({
    super.key,
    required this.selectedPriority,
    required this.onPriorityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildPriorityPill('Cao')),
        const SizedBox(width: 8),
        Expanded(child: _buildPriorityPill('Trung bình')),
        const SizedBox(width: 8),
        Expanded(child: _buildPriorityPill('Thấp')),
      ],
    );
  }

  Widget _buildPriorityPill(String level) {
    bool isSelected = selectedPriority == level;
    return GestureDetector(
      onTap: () {
        onPriorityChanged(level);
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
