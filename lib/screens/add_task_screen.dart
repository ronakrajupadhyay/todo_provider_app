import 'package:flutter/material.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  // 🔑 Form key
  final _formKey = GlobalKey<FormState>();

  // 🎯 Controllers
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _dateController = TextEditingController();

  String _priority = 'Medium';

  // ✅ Common validator
  String? requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Required field';
    }
    return null;
  }

  // 📅 Date picker
  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null) {
      _dateController.text =
      "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
    }
  }

  // 🚀 Submit
  void _submit() {
    if (_formKey.currentState!.validate()) {
      print("Title: ${_titleController.text}");
      print("Description: ${_descriptionController.text}");
      print("Due Date: ${_dateController.text}");
      print("Priority: $_priority}");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task Added')),
      );

      _formKey.currentState!.reset();
      _dateController.clear();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Task"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // 📝 Title
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
                validator: requiredValidator,
              ),

              const SizedBox(height: 16),

              // 🧾 Description
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Description",
                  border: OutlineInputBorder(),
                ),
                validator: requiredValidator,
              ),

              const SizedBox(height: 16),

              // 📅 Due Date
              TextFormField(
                controller: _dateController,
                readOnly: true,
                onTap: _pickDate,
                decoration: const InputDecoration(
                  labelText: "Due Date",
                  suffixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: requiredValidator,
              ),

              const SizedBox(height: 16),

              // ⚡ Priority
              DropdownButtonFormField<String>(
                value: _priority,
                decoration: const InputDecoration(
                  labelText: "Priority",
                  border: OutlineInputBorder(),
                ),
                items: ['Low', 'Medium', 'High']
                    .map(
                      (value) => DropdownMenuItem(
                    value: value,
                    child: Text(value),
                  ),
                )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _priority = value!;
                  });
                },
              ),

              const SizedBox(height: 24),

              // ✅ Button
              ElevatedButton(
                onPressed: _submit,
                child: const Text("Add Task"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
