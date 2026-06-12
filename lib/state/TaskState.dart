import '../model/task.dart';

class TaskState {
  final int currentTabIndex;
  final int currentNavIndex;
  final List<Task> tasks;
  final List<DateTime> calendar;
  final DateTime now;

  const TaskState({
    required this.currentTabIndex,
    required this.currentNavIndex,
    required this.tasks,
    required this.calendar,
    required this.now,
  });

  List<Task> get inProgressTasks => tasks.where((e) => !e.isCompleted).toList();

  List<Task> get completedTasks => tasks.where((e) => e.isCompleted).toList();

  TaskState copyWith({
    int? currentTabIndex,
    int? currentNavIndex,
    List<Task>? tasks,
    List<DateTime>? calendar,
    DateTime? now,
  }) {
    return TaskState(
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      currentNavIndex: currentNavIndex ?? this.currentNavIndex,
      tasks: tasks ?? this.tasks,
      calendar: calendar ?? this.calendar,
      now: now ?? this.now,
    );
  }
}
