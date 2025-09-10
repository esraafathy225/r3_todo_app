
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled26/blocs/task_bloc.dart';
import 'package:untitled26/blocs/task_event.dart';

import '../blocs/task_state.dart';
import '../components/custom_text_field.dart';
import '../components/task_item.dart';
import '../data/task_model.dart';

class TodoScreen extends StatelessWidget {
  TodoScreen({super.key});

  var title = TextEditingController();

  var subTitle = TextEditingController();

  var date = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Todo')),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TaskLoaded) {
            if (state.tasks.isEmpty) {
              return const Center(child: Text('No notes yet.'));
            }
            return ListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, index) {
                final task = state.tasks[index];
                return TaskItem(
                  task: task,
                );
              },
            );
          } else {
            return const Center(child: Text('Something went wrong.'));
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Container(
                width: double.infinity,
                color: Colors.amber,
                child: Column(
                  children: [
                    CustomTextField(label: 'Title', controller: title),
                    CustomTextField(label: 'subtitle', controller: subTitle),
                    CustomTextField(
                      label: 'date',
                      controller: date,
                      onClick: () {
                        showDatePicker(
                          context: context,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(Duration(days: 365)),
                        ).then((selectedDate) {
                          date.text = selectedDate.toString()   ?? '';
                        });
                      },
                    ),
                    ElevatedButton(
                      onPressed: () {
                        var model = TaskModel(
                          title: title.text,
                          subtitle: subTitle.text,
                          date: DateTime.tryParse(date.text) ?? DateTime.now()
                        );
                        context.read<TaskBloc>().add(AddTask(model));
                        title.clear();
                        subTitle.clear();
                        Navigator.pop(context); // remove bottom sheet
                      },
                      child: Text('Create Task'),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}