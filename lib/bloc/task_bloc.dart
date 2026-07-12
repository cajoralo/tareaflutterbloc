import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/task.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(const TaskState()) {
    on<AddTask>(_onAddTask);
    on<ToggleTask>(_onToggleTask);
    on<DeleteTask>(_onDeleteTask);
  }

  void _onAddTask(
    AddTask event,
    Emitter<TaskState> emit,
  ) {
    final String title = event.title.trim();

    if (title.isEmpty) {
      return;
    }

    final Task newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
    );

    final List<Task> updatedTasks = List<Task>.from(state.tasks)
      ..add(newTask);

    emit(TaskState(tasks: updatedTasks));
  }

  void _onToggleTask(
    ToggleTask event,
    Emitter<TaskState> emit,
  ) {
    final List<Task> updatedTasks = state.tasks.map((task) {
      if (task.id == event.id) {
        return task.copyWith(
          completed: !task.completed,
        );
      }

      return task;
    }).toList();

    emit(TaskState(tasks: updatedTasks));
  }

  void _onDeleteTask(
    DeleteTask event,
    Emitter<TaskState> emit,
  ) {
    final List<Task> updatedTasks = state.tasks
        .where((task) => task.id != event.id)
        .toList();

    emit(TaskState(tasks: updatedTasks));
  }
}