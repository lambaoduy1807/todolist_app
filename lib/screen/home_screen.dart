import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/task_bloc.dart';
import '../component/add_task_bottom_sheet.dart';
import '../component/bottom_nav_bar.dart';
import '../component/calendar_strip.dart';
import '../component/header_card.dart';
import '../component/search_filter_bar.dart';
import '../component/status_tabs.dart';
import '../component/task_card.dart';
import '../event/task_event.dart';
import '../service/CalculateTaskService.dart';
import '../state/home_state.dart';
import '../theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskBloc, HomeState>(
      builder: (context, state) {
        final todayTask = CallculateTask.IsActiveTime(
          state.alltasks,
          state.now,
        );
        final inProgressTasks = state.inProgressTasks;
        final completedTasks = state.completedTasks;
        final displayedTasks = state.currentTabIndex == 0
            ? inProgressTasks
            : completedTasks;
        final todayProgress = CallculateTask.calculateProgress(todayTask, state.now);

        return Scaffold(
          body: Stack(
            children: [
              CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: HeaderCard(
                      progressPercentage: todayProgress.percent,
                      inProgressCount: todayProgress.progress,
                      completedCount: todayProgress.completed,
                    ),
                  ),

                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        const SizedBox(height: 24),
                        const SearchFilterBar(),
                        const SizedBox(height: 24),

                        StatusTabs(
                          currentIndex: state.currentTabIndex,
                          inProgressCount: inProgressTasks.length,
                          completedCount: completedTasks.length,
                          onTabChanged: (index) {
                            context.read<TaskBloc>().add(ChangeTab(index));
                          },
                        ),

                        const SizedBox(height: 24),
                        CalendarStrip(currentDate: state.curent, alltasks: state.alltasks),
                        const SizedBox(height: 24),

                        if (state.currentTabIndex == 1 &&
                            completedTasks.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton.icon(
                                onPressed: () {
                                  context.read<TaskBloc>().add(
                                    DeleteAllCompleted(),
                                  );
                                },
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: AppColors.error,
                                ),
                                label: const Text(
                                  'Xóa tất cả đã hoàn thành',
                                  style: TextStyle(color: AppColors.error),
                                ),
                              ),
                            ),
                          ),
                      ]),
                    ),
                  ),

                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final task = displayedTasks[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: TaskCard(
                            task: task,
                            isCompletedOnDate: CallculateTask.isCompletedOnDate(task, state.curent),
                            onToggle: () {
                              context.read<TaskBloc>().add(
                                CompleteTask(task.id),
                              );
                            },
                          ),
                        );
                      }, childCount: displayedTasks.length),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              ),

              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: BottomNavBar(
                  currentIndex: state.currentNavIndex,
                  onTap: (index) {
                    context.read<TaskBloc>().add(ChangeTab(index));
                  },
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AddTaskDialog(current: state.curent),
              );
            },
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
