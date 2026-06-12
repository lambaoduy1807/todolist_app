part of 'task_bloc.dart';

mixin DataBlocLogic on Bloc<TaskEvent, TaskState> {

  Future<void> onAddTask(AddTask event, Emitter<TaskState> emit) async {
    final newTask = Task(
      id: state.tasks.length + 1,
      dateStart: event.dateStart,
      dateEnd: event.dateEnd,
      priority: event.priority,
      title: event.title,
      note: event.note,
      hasReminder: event.hasReminder,
      isCompleted: false,
      isPastDue: false,
    );
    await TaskStorage.addTask(newTask);
    state.alltasks.add(newTask);
    state.tasks.add(newTask);
    emit(state.copyWith(tasks: state.tasks));
  }

  Future<void> onEditTask(EditTask event, Emitter<TaskState> emit) async {
    final updated = [...state.tasks];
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
      );

      await TaskStorage.updateTask(task.id, editedTask);
      updated[index] = editedTask;
      emit(state.copyWith(tasks: updated));
    }
  }

  void onToggleTask(CompleteTask event, Emitter<TaskState> emit) {
    final updated = [...state.tasks];

    final index = updated.indexWhere((e) => e.id == event.id);

    if (index != -1) {
      final task = updated[index];

      updated[index] = Task(
        id: task.id,
        title: task.title,
        note: task.note,
        dateStart: task.dateStart,
        dateEnd: task.dateEnd,
        priority: task.priority,
        hasReminder: task.hasReminder,
        isCompleted: !task.isCompleted,
        isPastDue: task.isPastDue,
      );
    }

    emit(state.copyWith(tasks: updated));
  }

  void onDeleteCompleted(DeleteAllCompleted event, Emitter<TaskState> emit) {
    emit(
      state.copyWith(tasks: state.tasks.where((e) => !e.isCompleted).toList()),
    );
  }
}
