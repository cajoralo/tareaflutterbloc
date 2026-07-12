import '../models/task.dart';

class TaskState {
  final List<Task> tasks;

  const TaskState({
    this.tasks = const [],
  });

  int get pendingTasks {
    return tasks.where((task) => !task.completed).length;
  }
}