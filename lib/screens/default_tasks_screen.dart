import 'package:flutter/material.dart';
import '../models/default_task.dart';
import '../models/enums.dart';
import '../services/storage_service.dart';
import '../utils/category_utils.dart';
import '../dialogs/add_task_dialog.dart';

class DefaultTasksScreen extends StatefulWidget {
  final List<DefaultTask> defaultTasks;

  const DefaultTasksScreen({
    super.key,
    required this.defaultTasks,
  });

  @override
  State<DefaultTasksScreen> createState() => _DefaultTasksScreenState();
}

class _DefaultTasksScreenState extends State<DefaultTasksScreen> {
  late List<DefaultTask> _defaultTasks;

  @override
  void initState() {
    super.initState();
    _defaultTasks = List.from(widget.defaultTasks);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tareas Predeterminadas'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDefaultTaskDialog(context),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 4,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Resumen de tareas por categoría
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Resumen por Categoría',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: TaskCategory.values.map((category) {
                        final count = _defaultTasks.where((t) => t.category == category).length;
                        final enabledCount = _defaultTasks.where((t) => t.category == category && t.isEnabled).length;
                        return Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: CategoryUtils.getCategoryColor(category).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: CategoryUtils.getCategoryColor(category).withOpacity(0.3),
                              ),
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  CategoryUtils.getCategoryIcon(category),
                                  color: CategoryUtils.getCategoryColor(category),
                                  size: 24,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  CategoryUtils.getCategoryShortTitle(category),
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: CategoryUtils.getCategoryColor(category),
                                  ),
                                ),
                                Text(
                                  '$enabledCount/$count',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: CategoryUtils.getCategoryColor(category).withOpacity(0.7),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Lista de tareas
            Expanded(
              child: ListView.builder(
                itemCount: _defaultTasks.length,
                itemBuilder: (context, index) {
                  final task = _defaultTasks[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: CategoryUtils.getCategoryColor(task.category).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          CategoryUtils.getCategoryIcon(task.category),
                          color: CategoryUtils.getCategoryColor(task.category),
                          size: 24,
                        ),
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          decoration: !task.isEnabled ? TextDecoration.lineThrough : null,
                          color: !task.isEnabled ? Colors.grey : null,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(CategoryUtils.getCategoryTitle(task.category)),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: task.isEnabled 
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              task.isEnabled ? 'Habilitada' : 'Deshabilitada',
                              style: TextStyle(
                                fontSize: 10,
                                color: task.isEnabled ? Colors.green : Colors.red,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Switch(
                            value: task.isEnabled,
                            onChanged: (value) {
                              setState(() {
                                task.isEnabled = value;
                              });
                              StorageService.saveDefaultTasks(_defaultTasks);
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _showDeleteDialog(context, task),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddDefaultTaskDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AddDefaultTaskDialog(
        onTaskAdded: (DefaultTask newTask) {
          setState(() {
            _defaultTasks.add(newTask);
          });
          StorageService.saveDefaultTasks(_defaultTasks);
        },
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, DefaultTask task) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Tarea'),
        content: Text('¿Estás seguro de que quieres eliminar "${task.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _defaultTasks.remove(task);
              });
              StorageService.saveDefaultTasks(_defaultTasks);
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
} 