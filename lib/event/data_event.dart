part of 'TaskEvent.dart';

class LoadTasks extends TaskEvent {}

class AddTask extends TaskEvent {
  final String title;
  final DateTime dateStart;
  final DateTime dateEnd;
  final String priority;
  final bool hasReminder;
  final bool isRepeat;

  AddTask({
    required this.title,
    required this.dateStart,
    required this.dateEnd,
    required this.priority,
    required this.hasReminder,
    required this.isRepeat,
  });
}

class CompleteTask extends TaskEvent {
  final int id;
  CompleteTask(this.id);
}

class DeleteTask extends TaskEvent {
  final String id;

  DeleteTask(this.id);
}

class DeleteAllCompleted extends TaskEvent {}
