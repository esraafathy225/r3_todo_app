import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled26/screens/todo_screen.dart';

import 'blocs/task_bloc.dart';
import 'blocs/task_event.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
          create: (_) => TaskBloc()..add(LoadTasks()),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Todo App',
            home:  TodoScreen(),
          )
      );
  }
}
