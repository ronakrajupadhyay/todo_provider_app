import 'package:flutter/material.dart';

class TaskProvider extends ChangeNotifier {
  // Todo list
  List<String> _tasks = [];

  // Getter
  List<String> get tasks => _tasks;

  // Add task
  void addTask(String task) {
    _tasks.add(task);
    notifyListeners(); // UI update karega
  }

  // Remove task
  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}
