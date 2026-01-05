import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';
import 'add_task_screen.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo App"),
        actions: [
          DropdownButton<SortBy>(
            value: provider.sortBy, // ✅ FIX
            underline: const SizedBox(),
            onChanged: (value) {
              if (value != null) provider.setSortBy(value);
            },
            items: SortBy.values.map((sort) {
              return DropdownMenuItem(
                value: sort,
                child: Text(sort.name),
              );
            }).toList(),
          ),
        ],
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: TaskFilter.values.map((filter) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: Text(filter.name),
                  selected: provider.filter == filter, // ✅ FIX
                  onSelected: (_) => provider.setFilter(filter),
                ),
              );
            }).toList(),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: provider.filteredTasks.length,
              itemBuilder: (context, index) {
                final task = provider.filteredTasks[index];
                return ListTile(
                  title: Text(
                    task.title,
                    style: TextStyle(
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  trailing: Checkbox(
                    value: task.isCompleted,
                    onChanged: (_) => provider.toggleTask(task),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );
        },
      ),

    );
  }
}
