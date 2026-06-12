import '../model/task.dart';

class TaskState {
  final int currentTabIndex;
  final int currentNavIndex;
  final List<Task> alltasks;
  final List<Task> tasks;
  final DateTime now;

  const TaskState({
    required this.currentTabIndex,
    required this.currentNavIndex,
    required this.tasks,
    required this.now,
    required this.alltasks,
  });

  List<Task> get inProgressTasks => tasks.where((e) => !e.isCompleted).toList();

  List<Task> get completedTasks => tasks.where((e) => e.isCompleted).toList();

  TaskState copyWith({
    int? currentTabIndex,
    int? currentNavIndex,
    List<Task>? tasks,
    List<Task>? alltasks,
    List<DateTime>? calendar,
    DateTime? now,
  }) {
    return TaskState(
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      currentNavIndex: currentNavIndex ?? this.currentNavIndex,
      tasks: tasks ?? this.tasks,
      now: now ?? this.now,
      alltasks: alltasks ?? this.alltasks,
    );
  }
}
