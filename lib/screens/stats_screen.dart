import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../models/enums.dart';

import '../utils/category_utils.dart';

class StatsScreen extends StatelessWidget {
  final List<Todo> todos;

  const StatsScreen({
    super.key,
    required this.todos,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estadísticas Generales'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Estadísticas generales
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Resumen General',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildSimpleStatCard(
                            todos.length.toString(),
                            Icons.task_alt,
                            Colors.blue,
                          ),
                        ),
                        Expanded(
                          child: _buildSimpleStatCard(
                            todos.where((t) => t.status == TaskStatus.completed).length.toString(),
                            Icons.check_circle,
                            Colors.green,
                          ),
                        ),
                        Expanded(
                          child: _buildSimpleStatCard(
                            todos.where((t) => t.status == TaskStatus.pending).length.toString(),
                            Icons.schedule,
                            Colors.orange,
                          ),
                        ),
                        Expanded(
                          child: _buildSimpleStatCard(
                            todos.where((t) => t.status == TaskStatus.notCompleted).length.toString(),
                            Icons.cancel,
                            Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Leyenda de estados
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Leyenda de Estados',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Icon(Icons.task_alt, color: Colors.blue, size: 20),
                                  const SizedBox(width: 8),
                                  const Text('Total', style: TextStyle(fontSize: 12)),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  Icon(Icons.schedule, color: Colors.orange, size: 20),
                                  const SizedBox(width: 8),
                                  const Text('Pendientes', style: TextStyle(fontSize: 12)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Icon(Icons.check_circle, color: Colors.green, size: 20),
                                  const SizedBox(width: 8),
                                  const Text('Completadas', style: TextStyle(fontSize: 12)),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  Icon(Icons.cancel, color: Colors.red, size: 20),
                                  const SizedBox(width: 8),
                                  const Text('No Completadas', style: TextStyle(fontSize: 12)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Estadísticas por categoría
            ...TaskCategory.values.map((category) {
              final categoryTodos = todos.where((t) => t.category == category).toList();
              final completedCount = categoryTodos.where((t) => t.status == TaskStatus.completed).length;
              final totalCount = categoryTodos.length;
              final progress = totalCount > 0 ? completedCount / totalCount : 0.0;

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            CategoryUtils.getCategoryIcon(category),
                            color: CategoryUtils.getCategoryColor(category),
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              CategoryUtils.getCategoryTitle(category),
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ),
                          Text(
                            '$completedCount/$totalCount',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: CategoryUtils.getCategoryColor(category),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: progress,
                        backgroundColor: CategoryUtils.getCategoryColor(category).withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(CategoryUtils.getCategoryColor(category)),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${(progress * 100).toStringAsFixed(1)}% completado',
                            style: TextStyle(
                              fontSize: 12,
                              color: CategoryUtils.getCategoryColor(category),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '${categoryTodos.where((t) => t.isDefault).length} por defecto',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSimpleStatCard(String value, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
} 