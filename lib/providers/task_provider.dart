import 'package:flutter/material.dart';

class Task {
  String title;
  bool isCompleted;

  Task({required this.title, this.isCompleted = false});
}

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  // CREATE
  void addTask(String title) {
    _tasks.add(Task(title: title));
    notifyListeners();
  }

  // UPDATE (toggle complete)
  void toggleTask(int index) {
    _tasks[index].isCompleted = !_tasks[index].isCompleted;
    notifyListeners();
  }

  // UPDATE (edit title)
  void editTask(int index, String newTitle) {
    _tasks[index].title = newTitle;
    notifyListeners();
  }

  // DELETE
  void deleteTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}
