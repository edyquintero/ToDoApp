import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../models/enums.dart';
import '../utils/date_utils.dart' as app_date_utils;
import '../utils/category_utils.dart';

class MonthlyReportScreen extends StatelessWidget {
  final List<Todo> todos;

  const MonthlyReportScreen({
    super.key,
    required this.todos,
  });

  @override
  Widget build(BuildContext context) {
    final currentMonth = DateTime.now().month;
    final currentYear = DateTime.now().year;
    final monthTodos = todos.where((todo) => 
      todo.createdAt.month == currentMonth && todo.createdAt.year == currentYear
    ).toList();
    
    final monthName = app_date_utils.AppDateUtils.getMonthName(currentMonth);
    final completedCount = monthTodos.where((t) => t.status == TaskStatus.completed).length;
    final notCompletedCount = monthTodos.where((t) => t.status == TaskStatus.notCompleted).length;
    final pendingCount = monthTodos.where((t) => t.status == TaskStatus.pending).length;
    final totalCount = monthTodos.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Reporte de $monthName $currentYear'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Resumen general del mes
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Resumen General de $monthName',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildSimpleStatCard(
                            totalCount.toString(),
                            Icons.task_alt,
                            Colors.blue,
                          ),
                        ),
                        Expanded(
                          child: _buildSimpleStatCard(
                            completedCount.toString(),
                            Icons.check_circle,
                            Colors.green,
                          ),
                        ),
                        Expanded(
                          child: _buildSimpleStatCard(
                            notCompletedCount.toString(),
                            Icons.cancel,
                            Colors.red,
                          ),
                        ),
                        Expanded(
                          child: _buildSimpleStatCard(
                            pendingCount.toString(),
                            Icons.schedule,
                            Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Resumen por categoría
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
                    const SizedBox(height: 16),
                    ...TaskCategory.values.map((category) {
                      final categoryTodos = monthTodos.where((t) => t.category == category).toList();
                      final categoryCompleted = categoryTodos.where((t) => t.status == TaskStatus.completed).length;
                      final categoryTotal = categoryTodos.length;
                      
                      if (categoryTotal == 0) return const SizedBox.shrink();
                      
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: CategoryUtils.getCategoryColor(category).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: CategoryUtils.getCategoryColor(category).withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              CategoryUtils.getCategoryIcon(category),
                              color: CategoryUtils.getCategoryColor(category),
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    CategoryUtils.getCategoryTitle(category),
                                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    '$categoryCompleted/$categoryTotal completadas',
                                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '${(categoryTotal > 0 ? categoryCompleted / categoryTotal * 100 : 0).toStringAsFixed(1)}%',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: CategoryUtils.getCategoryColor(category),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Lista de tareas del mes
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Todas las Tareas del Mes',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),
                    ...monthTodos.map((todo) => _buildReportTodoItem(todo)).toList(),
                  ],
                ),
              ),
            ),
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

  Widget _buildReportTodoItem(Todo todo) {
    Color statusColor = Colors.grey;
    IconData statusIcon = Icons.radio_button_unchecked;
    
    switch (todo.status) {
      case TaskStatus.pending:
        statusColor = CategoryUtils.getCategoryColor(todo.category);
        statusIcon = Icons.radio_button_unchecked;
        break;
      case TaskStatus.completed:
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        break;
      case TaskStatus.notCompleted:
        statusColor = Colors.red;
        statusIcon = Icons.cancel;
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: statusColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: ListTile(
        leading: Icon(
          statusIcon,
          color: statusColor,
          size: 24,
        ),
        title: Text(
          todo.title,
          style: TextStyle(
            fontSize: 14,
            decoration: todo.status == TaskStatus.completed
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: todo.status == TaskStatus.completed
                ? Colors.grey[600]
                : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${CategoryUtils.getCategoryTitle(todo.category)} • ${app_date_utils.AppDateUtils.formatDate(todo.createdAt)}',
              style: TextStyle(fontSize: 12),
            ),
            if (todo.isDefault)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: CategoryUtils.getCategoryColor(todo.category).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Por defecto',
                  style: TextStyle(
                    fontSize: 10,
                    color: CategoryUtils.getCategoryColor(todo.category),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
        trailing: Icon(
          CategoryUtils.getCategoryIcon(todo.category),
          color: CategoryUtils.getCategoryColor(todo.category),
          size: 20,
        ),
      ),
    );
  }
} 