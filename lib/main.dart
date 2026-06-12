import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todolist/screen/home_screen.dart';

import 'bloc/TaskBloc.dart';
import 'event/TaskEvent.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => TaskBloc()..add(InitApp()),
      child: const MyApp(),
    ),
  );
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}
