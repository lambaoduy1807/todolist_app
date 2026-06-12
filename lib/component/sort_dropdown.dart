import 'package:flutter/material.dart';
import 'package:todolist/theme/app_colors.dart';

enum SortOption { dueDate, priority, creationDate }

class SortDropdown extends StatefulWidget {
  final SortOption initialValue;
  final ValueChanged<SortOption> onSortChanged;

  const SortDropdown({
    super.key,
    this.initialValue = SortOption.dueDate,
    required this.onSortChanged,
  });

  @override
  State<SortDropdown> createState() => _SortDropdownState();
}

class _SortDropdownState extends State<SortDropdown> {
  late SortOption _selectedOption;

  final Color _primaryPurple = AppColors.primary;
  final Color _textDark = AppColors.textDark;
  final Color _textGray = AppColors.textGray;
  final Color _selectedBg = AppColors.primaryLightSelected; // Nền tím nhạt cho item được chọn

  @override
  void initState() {
    super.initState();
    _selectedOption = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<SortOption>(
      initialValue: _selectedOption,
      onSelected: (SortOption item) {
        setState(() {
          _selectedOption = item;
        });
        widget.onSortChanged(item);
      },
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: AppColors.white,
      elevation: 8,
      shadowColor: AppColors.black12,
      // Đẩy menu xuống dưới nút
      offset: const Offset(0, 56),
      // Bỏ padding mặc định của list menu
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          Icons.tune_rounded, // Icon bộ lọc tương tự thiết kế
          color: _primaryPurple,
        ),
      ),
      itemBuilder: (BuildContext context) => <PopupMenuEntry<SortOption>>[
        // Header
        PopupMenuItem<SortOption>(
          enabled: false,
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'SẮP XẾP THEO',
            style: TextStyle(
              fontSize: 12,
              color: _textGray,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        // Các tùy chọn
        _buildMenuItem(SortOption.dueDate, 'Ngày đến hạn'),
        _buildMenuItem(SortOption.priority, 'Mức độ ưu tiên'),
        _buildMenuItem(SortOption.creationDate, 'Ngày tạo'),
      ],
    );
  }

  PopupMenuItem<SortOption> _buildMenuItem(SortOption option, String label) {
    bool isSelected = _selectedOption == option;

    return PopupMenuItem<SortOption>(
      value: option,
      padding: EdgeInsets.zero,
      height: 48, // Chiều cao cố định cho mỗi mục
      child: Container(
        color: isSelected ? _selectedBg : AppColors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected ? _primaryPurple : _textDark,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 14,
              ),
            ),
            if (isSelected)
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _primaryPurple,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
