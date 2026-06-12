part of 'TaskBloc.dart';

mixin DataBlocLogic on Bloc<TaskEvent, TaskState> {
  void onAddTask(AddTask event, Emitter<TaskState> emit) {
    final newTask = Task(
      id: state.tasks.length + 1,
      dateStart: event.dateStart,
      dateEnd: event.dateEnd,
      priority: event.priority,
      title: event.title,
      hasReminder: event.hasReminder,
      isCompleted: false,
      isPastDue: false,
    );
    state.tasks.add(newTask);
    emit(state.copyWith(tasks: state.tasks));
  }

  void onToggleTask(CompleteTask event, Emitter<TaskState> emit) {
    final updated = [...state.tasks];

    final index = updated.indexWhere((e) => e.id == event.id);

    if (index != -1) {
      final task = updated[index];

      updated[index] = Task(
        id: task.id,
        title: task.title,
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
