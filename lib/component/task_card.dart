import 'package:flutter/material.dart';
import '../model/task.dart';
import '../theme/app_colors.dart';
import 'task_card_header.dart';
import 'task_card_details.dart';
import 'task_card_actions.dart';

class TaskCard extends StatefulWidget {
  final Task task;
  final VoidCallback onToggle;

  const TaskCard({super.key, required this.task, required this.onToggle});

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  bool _isExpanded = false;

  Color _getPriorityColor() {
    switch (widget.task.priority) {
      case 'high':
        return AppColors.error;
      case 'medium':
        return AppColors.warning;
      case 'low':
        return AppColors.success;
      default:
        return AppColors.textSecondary;
    }
  }

  String _getPriorityText() {
    switch (widget.task.priority) {
      case 'high':
        return 'Cao';
      case 'medium':
        return 'Trung bình';
      case 'low':
        return 'Thấp';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final priorityColor = _getPriorityColor();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Left border color
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 4,
            child: Container(
              decoration: BoxDecoration(
                color: priorityColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TaskCardHeader(
                  task: widget.task,
                  onToggle: widget.onToggle,
                  onExpand: () {
                    setState(() {
                      _isExpanded = !_isExpanded;
                    });
                  },
                  isExpanded: _isExpanded,
                  priorityColor: priorityColor,
                  priorityText: _getPriorityText(),
                ),
                if (_isExpanded) ...[
                  const SizedBox(height: 16),
                  const Divider(color: AppColors.border, height: 1),
                  const SizedBox(height: 16),
                  TaskCardDetails(task: widget.task),
                  const SizedBox(height: 20),
                  TaskCardActions(task: widget.task),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
