import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Todo App")),

      // ✅ FAB added (navigation)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add-task');
        },
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [

          // 🔹 Task count
          Selector<TaskProvider, int>(
            selector: (_, provider) => provider.tasks.length,
            builder: (_, count, __) {
              return Padding(
                padding: const EdgeInsets.all(8),
                child: Text("Total Tasks: $count"),
              );
            },
          ),

          // 🔹 Inline Add Task (unchanged)
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Enter task",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                context.read<TaskProvider>().addTask(controller.text);
                controller.clear();
              }
            },
            child: const Text("Add Task"),
          ),

          const SizedBox(height: 10),

          // 🔹 Task List
          Expanded(
            child: Consumer<TaskProvider>(
              builder: (context, provider, _) {
                return ListView.builder(
                  itemCount: provider.tasks.length,
                  itemBuilder: (context, index) {
                    final task = provider.tasks[index];

                    return ListTile(
                      leading: Checkbox(
                        value: task.isCompleted,
                        onChanged: (_) {
                          context.read<TaskProvider>().toggleTask(index);
                        },
                      ),

                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          // ✏️ Edit
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () {
                              _showEditDialog(context, index, task.title);
                            },
                          ),

                          // 🗑 Delete
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              context.read<TaskProvider>().deleteTask(index);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Edit dialog (INSIDE class – VERY IMPORTANT)
  void _showEditDialog(BuildContext context, int index, String oldTitle) {
    final TextEditingController editController =
    TextEditingController(text: oldTitle);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Task"),
        content: TextField(controller: editController),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              context
                  .read<TaskProvider>()
                  .editTask(index, editController.text);
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}
