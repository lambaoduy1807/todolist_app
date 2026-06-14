part of 'task_bloc.dart';

mixin DataBlocLogic on Bloc<TaskEvent, HomeState> {
  Future<void> onAddTask(AddTask event, Emitter<HomeState> emit) async {
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      dateStart: event.dateStart,
      dateEnd: event.dateEnd,
      priority: event.priority,
      title: event.title,
      note: event.note,
      hasReminder: event.hasReminder,
      isCompleted: false,
      isPastDue: false,
      isRepeat: event.isRepeat,
      completedDates: [],
    );

    await TaskStorage.addTask(newTask);
    final alltasks = [...state.alltasks, newTask];
    emit(state.copyWith(alltasks: alltasks, tasks: CallculateTask.IsActiveTime(alltasks, state.curent)));
  }

  Future<void> onEditTask(EditTask event, Emitter<HomeState> emit) async {
    final updated = [...state.alltasks];
    final index = updated.indexWhere((e) => e.id == event.id);

    if (index != -1) {
      final task = updated[index];
      final editedTask = Task(
        id: task.id,
        title: event.title,
        note: event.note,
        dateStart: event.dateStart,
        dateEnd: event.dateEnd,
        priority: event.priority,
        hasReminder: event.hasReminder,
        isCompleted: task.isCompleted,
        isPastDue: task.isPastDue,
        isRepeat: event.isRepeat,
        completedDates: task.completedDates,
      );

      await TaskStorage.updateTask(task.id, editedTask);
      updated[index] = editedTask;
      emit(state.copyWith(alltasks: updated,tasks: CallculateTask.IsActiveTime(updated, state.curent)));
    }
  }

  Future<void> onToggleTask(CompleteTask event, Emitter<HomeState> emit) async {
    final updated = [...state.alltasks];
    final index = updated.indexWhere((e) => e.id == event.id);

    if (index != -1) {
      final task = updated[index];
      
      bool newIsCompleted = task.isCompleted;
      List<DateTime> newCompletedDates = List.from(task.completedDates);
      DateTime newDateEnd = task.dateEnd;

      if (task.isRepeat) {
        bool isCompletedOnCurrentDate = CallculateTask.isCompletedOnDate(task, state.curent);
        if (isCompletedOnCurrentDate) {
          newCompletedDates.removeWhere((d) => CallculateTask.isSameDate(d, state.curent));
        } else {
          newCompletedDates.add(state.curent);
        }
      } else {
        newIsCompleted = !task.isCompleted;
        newDateEnd = newIsCompleted ? DateTime.now() : task.dateEnd;
      }

      updated[index] = Task(
        id: task.id,
        title: task.title,
        note: task.note,
        dateStart: task.dateStart,
        dateEnd: newDateEnd,
        priority: task.priority,
        hasReminder: task.hasReminder,
        isCompleted: newIsCompleted,
        isPastDue: task.isPastDue,
        isRepeat: task.isRepeat,
        completedDates: newCompletedDates,
      );
      await TaskStorage.updateTask(task.id, updated[index]);
    }

    emit(state.copyWith(alltasks: updated,tasks:CallculateTask.IsActiveTime(updated, state.curent)));
  }

  void onDeleteCompleted(DeleteAllCompleted event, Emitter<HomeState> emit) {
    for (var task in state.alltasks) {
      if (!task.isRepeat && task.isCompleted) {
        TaskStorage.deleteTask(task.id);
      }
    }
    
    final updated = state.alltasks.where((e) => e.isRepeat || !e.isCompleted).toList();
    emit(state.copyWith(alltasks: updated, tasks: CallculateTask.IsActiveTime(updated, state.curent)));
  }

  void onDeleteTask(DeleteTask event, Emitter<HomeState> emit) {
    TaskStorage.deleteTask(event.id);
    List<Task> alltasks = state.alltasks
        .where((e) => e.id != event.id)
        .toList();
    emit(state.copyWith(alltasks: alltasks, tasks: CallculateTask.IsActiveTime(alltasks, state.curent)));
  }
}
