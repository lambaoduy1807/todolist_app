part of 'task_bloc.dart';

mixin TabBlocLogic on Bloc<TaskEvent, HomeState> {
  void onInitApp(InitApp event, Emitter<HomeState> emit) {
    DateTime now = state.now;
    List<Task> alltasks = TaskStorage.getTasks();
    List<Task> tasks =CallculateTask.IsActiveTime(alltasks, now);
    emit(state.copyWith(alltasks: alltasks, tasks: tasks));
  }

  void onChangeTab(ChangeTab event, Emitter<HomeState> emit) {
    emit(
      state.copyWith(
        currentTabIndex: event.index,
        currentNavIndex: event.index,
      ),
    );
  }

  void onChangeDate(ChangeCurrentDate event, Emitter<HomeState> emit) {
    List<Task> tasks = CallculateTask.IsActiveTime(state.alltasks, event.date);
    emit(state.copyWith(current: event.date, tasks: tasks));
  }
}
