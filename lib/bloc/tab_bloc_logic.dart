part of 'TaskBloc.dart';

mixin TabBlocLogic on Bloc<TaskEvent, TaskState> {
  void onInitApp(InitApp event, Emitter<TaskState> emit) {
    List<Task> tasks = [];
    DateTime now = state.now;
    List<DateTime> calendar = [
      now,
      DateTime(now.year, now.month, now.day + 1),
      DateTime(now.year, now.month, now.day + 2),
      DateTime(now.year, now.month, now.day + 3),
      DateTime(now.year, now.month, now.day + 4),
      DateTime(now.year, now.month, now.day + 5),
      DateTime(now.year, now.month, now.day + 6),
    ];
    emit(
      state.copyWith(
        tasks: tasks,
        calendar: calendar,
      ),
    );
  }

  void onChangeTab(ChangeTab event, Emitter<TaskState> emit) {
    emit(
      state.copyWith(
        currentTabIndex: event.index,
        currentNavIndex: event.index,
      ),
    );
  }

  void onChangeDate(ChangeCurrentDate event, Emitter<TaskState> emit) {
    emit(state.copyWith(now: event.date));
  }
}
