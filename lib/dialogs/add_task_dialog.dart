import 'package:flutter/material.dart';
import '../models/default_task.dart';
import '../models/enums.dart';
import '../utils/category_utils.dart';

class AddDefaultTaskDialog extends StatefulWidget {
  final Function(DefaultTask) onTaskAdded;

  const AddDefaultTaskDialog({
    super.key,
    required this.onTaskAdded,
  });

  @override
  State<AddDefaultTaskDialog> createState() => _AddDefaultTaskDialogState();
}

class _AddDefaultTaskDialogState extends State<AddDefaultTaskDialog> {
  final titleController = TextEditingController();
  TaskCategory selectedCategory = TaskCategory.daily;

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Agregar Tarea Predeterminada'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: 'Título de la tarea',
              hintText: 'Ej: Hacer ejercicio',
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<TaskCategory>(
            value: selectedCategory,
            decoration: const InputDecoration(
              labelText: 'Categoría',
            ),
            items: TaskCategory.values.map((category) {
              return DropdownMenuItem(
                value: category,
                child: Row(
                  children: [
                    Icon(CategoryUtils.getCategoryIcon(category), 
                         color: CategoryUtils.getCategoryColor(category)),
                    const SizedBox(width: 8),
                    Text(CategoryUtils.getCategoryTitle(category)),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedCategory = value!;
              });
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            if (titleController.text.trim().isNotEmpty) {
              final newTask = DefaultTask(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: titleController.text.trim(),
                category: selectedCategory,
              );
              widget.onTaskAdded(newTask);
              Navigator.of(context).pop();
            }
          },
          child: const Text('Agregar'),
        ),
      ],
    );
  }
} 