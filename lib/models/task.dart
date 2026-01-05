class Task {
  String title;
  bool isCompleted;
  DateTime createdAt;
  int priority;

  Task({
    required this.title,
    this.isCompleted = false,
    required this.createdAt,
    required this.priority,
  });
}
