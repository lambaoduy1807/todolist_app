part of 'task_bloc.dart';

mixin TabBlocLogic on Bloc<TaskEvent, TaskState> {
  void onInitApp(InitApp event, Emitter<TaskState> emit) {
    DateTime now = state.now;
    List<Task> alltasks = TaskStorage.getTasks();
    List<Task> tasks = alltasks
        .where(
          (e) =>
              e.dateStart.isBefore(now) && e.dateEnd.isAfter(now) ||
              e.dateStart == now ||
              e.dateEnd == now,
        )
        .toList();
    emit(state.copyWith(alltasks: alltasks, tasks: tasks));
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
    print(event.date.day);
    List<Task> tasks = state.alltasks
        .where(
          (e) =>
      e.dateStart.isBefore(event.date) && e.dateEnd.isAfter(event.date) ||
          e.dateStart == event.date ||
          e.dateEnd == event.date,
    ).toList();
    emit(state.copyWith(now: event.date, tasks: tasks));
  }
}
