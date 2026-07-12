abstract class TaskEvent {}

class AddTask extends TaskEvent {
  final String title;

  AddTask(this.title);
}

class ToggleTask extends TaskEvent {
  final int id;

  ToggleTask(this.id);
}

class DeleteTask extends TaskEvent {
  final int id;

  DeleteTask(this.id);
}