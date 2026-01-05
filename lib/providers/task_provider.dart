import 'package:flutter/material.dart';
import '../models/task.dart';

enum TaskFilter { all, active, completed }
enum SortBy { date, priority }

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  TaskFilter _filter = TaskFilter.all;
  SortBy _sortBy = SortBy.date;

  // 👇 PUBLIC GETTERS (IMPORTANT)
  TaskFilter get filter => _filter;
  SortBy get sortBy => _sortBy;

  List<Task> get filteredTasks {
    List<Task> filtered = List.from(_tasks);

    if (_filter == TaskFilter.active) {
      filtered = filtered.where((t) => !t.isCompleted).toList();
    } else if (_filter == TaskFilter.completed) {
      filtered = filtered.where((t) => t.isCompleted).toList();
    }

    if (_sortBy == SortBy.date) {
      filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } else {
      filtered.sort((a, b) => a.priority.compareTo(b.priority));
    }

    return filtered;
  }

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void toggleTask(Task task) {
    task.isCompleted = !task.isCompleted;
    notifyListeners();
  }

  void setFilter(TaskFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  void setSortBy(SortBy sortBy) {
    _sortBy = sortBy;
    notifyListeners();
  }
}
