import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled26/blocs/task_event.dart';
import 'package:untitled26/blocs/task_state.dart';

import '../data/task_database.dart';


class TaskBloc extends Bloc<TaskEvent, TaskState> {


  TaskBloc() : super(TaskInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<UpdateTask>(_onUpdateTask);
    on<DeleteTask>(_onDeleteTask);
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    try {
      final tasks = await TaskDatabase.instance.getTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError('Failed to load tasks'));
    }
  }

  Future<void> _onAddTask(AddTask event, Emitter<TaskState> emit) async {
    await TaskDatabase.instance.createTask(event.task);
    add(LoadTasks());
  }

  Future<void> _onUpdateTask(UpdateTask event, Emitter<TaskState> emit) async {
    if (event.task.id != null) {
      await TaskDatabase.instance.updateTask(event.task, event.task.id!);
      add(LoadTasks());
    }
  }

  Future<void> _onDeleteTask(DeleteTask event, Emitter<TaskState> emit) async {
    await TaskDatabase.instance.deleteTask(event.id);
    add(LoadTasks());
  }
}