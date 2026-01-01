import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo (Provider)"),
      ),
      body: Column(
        children: [

          // ✅ Selector (optimized rebuild)
          Selector<TaskProvider, int>(
            selector: (context, provider) => provider.tasks.length,
            builder: (context, count, child) {
              return Padding(
                padding: const EdgeInsets.all(8),
                child: Text("Total Tasks: $count"),
              );
            },
          ),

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

          // ✅ context.read (no rebuild)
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

          // ✅ Consumer (list rebuild only)
          Expanded(
            child: Consumer<TaskProvider>(
              builder: (context, provider, child) {
                return ListView.builder(
                  itemCount: provider.tasks.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(provider.tasks[index]),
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
}
