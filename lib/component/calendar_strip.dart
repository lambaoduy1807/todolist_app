import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:todolist/bloc/TaskBloc.dart';
import 'package:todolist/event/TaskEvent.dart';

import '../state/TaskState.dart';
import 'package:todolist/theme/app_colors.dart';

class CalendarStrip extends StatefulWidget {
  final TaskState state;

  const CalendarStrip({super.key, required this.state});

  @override
  State<CalendarStrip> createState() => _CalendarStripState();
}

class _CalendarStripState extends State<CalendarStrip> {
  late PageController _pageController;
  final int initialPage = 50000;
  late DateTime baseDate;
  late int currentPage;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: initialPage);
    currentPage = initialPage;
    final now = DateTime.now();
    baseDate = DateTime(now.year, now.month, now.day);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    DateTime currentWeekStart =
        baseDate.add(Duration(days: (currentPage - initialPage) * 7));
    String monthYearText =
        'Th${currentWeekStart.month} ${currentWeekStart.year}';

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              monthYearText,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Row(
              children: [
                _buildNavButton(
                  Icons.chevron_left,
                  onTap: () {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                ),
                const SizedBox(width: 8),
                _buildNavButton(
                  Icons.chevron_right,
                  onTap: () {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                ),
              ],
            )
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 85,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            itemBuilder: (context, pageIndex) {
              DateTime pageStartDate =
                  baseDate.add(Duration(days: (pageIndex - initialPage) * 7));
              List<DateTime> weekDates = List.generate(
                  7, (index) => pageStartDate.add(Duration(days: index)));

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(weekDates.length, (index) {
                  final date = weekDates[index];
                  final stateNow = widget.state.now;
                  final isActive = date.year == stateNow.year &&
                      date.month == stateNow.month &&
                      date.day == stateNow.day;

                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      context.read<TaskBloc>().add(
                            ChangeCurrentDate(date),
                          );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.primary : AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            DateFormat('EEE').format(date),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: isActive
                                  ? AppColors.white
                                  : AppColors.textTertiary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            date.day.toString(),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isActive
                                  ? AppColors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNavButton(IconData icon, {VoidCallback? onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(
            icon,
            size: 16,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
