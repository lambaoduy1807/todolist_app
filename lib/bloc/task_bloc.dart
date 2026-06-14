
import '../service/CalculateTaskService.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../event/task_event.dart';
import '../model/task.dart';
import '../repository/box_repository.dart';
import '../state/home_state.dart';

part 'data_bloc_logic.dart';
part 'tab_bloc_logic.dart';

class TaskBloc extends Bloc<TaskEvent, HomeState>
    with TabBlocLogic, DataBlocLogic {
  TaskBloc()
    : super(
        HomeState(
          currentTabIndex: 0,
          currentNavIndex: 0,
          tasks: const [],
          now: DateTime.now(),
          alltasks: [],
          curent: DateTime.now(),
        ),
      ) {
    on<InitApp>(onInitApp);
    on<ChangeTab>(onChangeTab);
    on<ChangeCurrentDate>(onChangeDate);

    on<CompleteTask>(onToggleTask);
    on<DeleteAllCompleted>(onDeleteCompleted);
    on<AddTask>(onAddTask);
    on<EditTask>(onEditTask);
    on<DeleteTask>(onDeleteTask);
  }
}
