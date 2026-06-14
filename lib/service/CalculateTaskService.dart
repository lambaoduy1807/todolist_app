import '../model/task.dart';

class CallculateTask {
  static bool isSameDate(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  static bool isCompletedOnDate(Task task, DateTime date) {
    if (task.isRepeat) {
      return task.completedDates.any((d) => isSameDate(d, date));
    }
    return task.isCompleted;
  }

  static List<Task> IsActiveTime(List<Task> listTask, DateTime curent) {
    List<Task> tasks = listTask
        .where(
          (e) {
            if (e.isRepeat) {
              return e.dateStart.isBefore(curent) || isSameDate(e.dateStart, curent);
            } else {
              return e.dateStart.isBefore(curent) && e.dateEnd.isAfter(curent) ||
                isSameDate(e.dateStart, curent) ||
                isSameDate(e.dateEnd, curent);
            }
          }
        )
        .toList();
    return tasks;
  }

  static ({int progress, int completed, int percent}) calculateProgress(
    List<Task> listTask, DateTime curent,
  ) {
    final completedTasks = listTask.where((e) => isCompletedOnDate(e, curent)).toList();
    final progress = listTask.length - completedTasks.length;

    final percent = listTask.isEmpty
        ? 0
        : completedTasks.length * 100 ~/ listTask.length;

    return (
      progress: progress,
      completed: completedTasks.length,
      percent: percent,
    );
  }
}
