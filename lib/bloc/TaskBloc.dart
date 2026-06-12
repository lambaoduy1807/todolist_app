import 'package:flutter_bloc/flutter_bloc.dart';

import '../event/TaskEvent.dart';
import '../model/task.dart';
import '../state/TaskState.dart';

part 'tab_bloc_logic.dart';
part 'data_bloc_logic.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> with TabBlocLogic, DataBlocLogic {
  TaskBloc()
    : super(
        TaskState(
          currentTabIndex: 0,
          currentNavIndex: 0,
          tasks: const [],
          calendar: const [],
          now: DateTime.now(),
        ),
      ) {
    on<InitApp>(onInitApp);
    on<ChangeTab>(onChangeTab);
    on<ChangeCurrentDate>(onChangeDate);

    on<CompleteTask>(onToggleTask);
    on<DeleteAllCompleted>(onDeleteCompleted);
    on<AddTask>(onAddTask);
  }
}

