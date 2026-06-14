import 'package:hive/hive.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
class Task {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;
  
  @HiveField(9, defaultValue: '')
  final String note;

  @HiveField(2)
  final DateTime dateStart;

  @HiveField(3)
  final DateTime dateEnd;

  @HiveField(4)
  final String priority;

  @HiveField(5)
  final bool hasReminder;

  @HiveField(6)
  final bool isCompleted;

  @HiveField(7)
  final bool isPastDue;

  @HiveField(8)
  final bool isRepeat;

  @HiveField(10, defaultValue: [])
  final List<DateTime> completedDates;

  Task({
    required this.id,
    required this.title,
    required this.dateStart,
    required this.dateEnd,
    required this.priority,
    this.hasReminder = false,
    this.isCompleted = false,
    this.isRepeat = false,
    this.isPastDue = false, required this.note,
    this.completedDates = const [],
  });
}
