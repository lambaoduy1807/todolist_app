part of 'task_event.dart';

class ChangeTab extends TaskEvent {
  final int index;

  ChangeTab(this.index);
}

class ChangeCurrentDate extends TaskEvent {
  final DateTime date;
  ChangeCurrentDate(this.date);
}
class ToleftCalendar extends TaskEvent{}
class TorightCalendar extends TaskEvent{}
class InitApp extends TaskEvent {}
