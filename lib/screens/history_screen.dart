import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../models/enums.dart';

import '../utils/date_utils.dart' as app_date_utils;
import '../utils/category_utils.dart';

class HistoryScreen extends StatelessWidget {
  final List<Todo> todos;

  const HistoryScreen({
    super.key,
    required this.todos,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Tareas'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Resumen del historial
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Resumen del Historial',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildHistoryStatItem(
                            'Total Tareas',
                            todos.length.toString(),
                            Icons.task,
                            Colors.blue,
                          ),
                        ),
                        Expanded(
                          child: _buildHistoryStatItem(
                            'Completadas',
                            todos.where((t) => t.status == TaskStatus.completed).length.toString(),
                            Icons.check_circle,
                            Colors.green,
                          ),
                        ),
                        Expanded(
                          child: _buildHistoryStatItem(
                            'No Completadas',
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
            // Opciones de filtro
            Expanded(
              child: ListView(
                children: [
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.calendar_today, size: 32),
                      title: const Text(
                        'Historial por Día',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Ver tareas organizadas por día específico',
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showDayHistoryDialog(context),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.view_week, size: 32),
                      title: const Text(
                        'Historial por Semana',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Ver tareas organizadas por semana',
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showWeekHistoryDialog(context),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.calendar_month, size: 32),
                      title: const Text(
                        'Historial por Mes',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Ver tareas organizadas por mes',
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showMonthHistoryDialog(context),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.calendar_today, size: 32),
                      title: const Text(
                        'Historial por Año',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Ver todas las tareas del año actual',
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _showYearHistoryDialog(context),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryStatItem(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: color.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showYearHistoryDialog(BuildContext context) {
    final currentYear = DateTime.now().year;
    final yearTodos = todos.where((todo) => todo.createdAt.year == currentYear).toList();
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            title: Text('Historial del Año $currentYear'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).pop(),
            ),
            backgroundColor: Theme.of(context).colorScheme.surface,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Resumen del año
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Resumen del Año $currentYear',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildHistoryStatItem(
                                'Total',
                                yearTodos.length.toString(),
                                Icons.task,
                                Colors.blue,
                              ),
                            ),
                            Expanded(
                              child: _buildHistoryStatItem(
                                'Completadas',
                                yearTodos.where((t) => t.status == TaskStatus.completed).length.toString(),
                                Icons.check_circle,
                                Colors.green,
                              ),
                            ),
                            Expanded(
                              child: _buildHistoryStatItem(
                                'No Completadas',
                                yearTodos.where((t) => t.status == TaskStatus.notCompleted).length.toString(),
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
                // Lista de tareas del año
                Expanded(
                  child: ListView.builder(
                    itemCount: yearTodos.length,
                    itemBuilder: (context, index) {
                      final todo = yearTodos[index];
                      return _buildHistoryTodoItem(todo);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showMonthHistoryDialog(BuildContext context) {
    final months = <String>{};
    for (Todo todo in todos) {
      final monthKey = '${todo.createdAt.month}/${todo.createdAt.year}';
      months.add(monthKey);
    }
    
    final sortedMonths = months.toList()..sort((a, b) {
      final aParts = a.split('/');
      final bParts = b.split('/');
      final aDate = DateTime(int.parse(aParts[1]), int.parse(aParts[0]));
      final bDate = DateTime(int.parse(bParts[1]), int.parse(bParts[0]));
      return bDate.compareTo(aDate);
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Historial por Mes'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).pop(),
            ),
            backgroundColor: Theme.of(context).colorScheme.surface,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView.builder(
              itemCount: sortedMonths.length,
              itemBuilder: (context, index) {
                final monthKey = sortedMonths[index];
                final parts = monthKey.split('/');
                final month = int.parse(parts[0]);
                final year = int.parse(parts[1]);
                final monthTodos = todos.where((todo) => 
                  todo.createdAt.month == month && todo.createdAt.year == year
                ).toList();
                
                final monthName = app_date_utils.AppDateUtils.getMonthName(month);
                final completedCount = monthTodos.where((t) => t.status == TaskStatus.completed).length;
                final totalCount = monthTodos.length;
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ExpansionTile(
                    title: Text(
                      '$monthName $year',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '$totalCount tareas • $completedCount/$totalCount completadas',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    children: monthTodos.map((todo) => _buildHistoryTodoItem(todo)).toList(),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _showWeekHistoryDialog(BuildContext context) {
    final weeks = <String>{};
    for (Todo todo in todos) {
      final weekKey = app_date_utils.AppDateUtils.getWeekKey(todo.createdAt);
      weeks.add(weekKey);
    }
    
    final sortedWeeks = weeks.toList()..sort((a, b) => b.compareTo(a));

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Historial por Semana'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).pop(),
            ),
            backgroundColor: Theme.of(context).colorScheme.surface,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView.builder(
              itemCount: sortedWeeks.length,
              itemBuilder: (context, index) {
                final weekKey = sortedWeeks[index];
                final weekTodos = todos.where((todo) => 
                  app_date_utils.AppDateUtils.getWeekKey(todo.createdAt) == weekKey
                ).toList();
                
                final completedCount = weekTodos.where((t) => t.status == TaskStatus.completed).length;
                final totalCount = weekTodos.length;
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ExpansionTile(
                    title: Text(
                      weekKey,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '$totalCount tareas • $completedCount/$totalCount completadas',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    children: weekTodos.map((todo) => _buildHistoryTodoItem(todo)).toList(),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _showDayHistoryDialog(BuildContext context) {
    // Primero mostrar selección de mes
    final months = <String>{};
    for (Todo todo in todos) {
      final monthKey = '${todo.createdAt.month}/${todo.createdAt.year}';
      months.add(monthKey);
    }
    
    final sortedMonths = months.toList()..sort((a, b) {
      final aParts = a.split('/');
      final bParts = b.split('/');
      final aDate = DateTime(int.parse(aParts[1]), int.parse(aParts[0]));
      final bDate = DateTime(int.parse(bParts[1]), int.parse(bParts[0]));
      return bDate.compareTo(aDate);
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Seleccionar Mes'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).pop(),
            ),
            backgroundColor: Theme.of(context).colorScheme.surface,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView.builder(
              itemCount: sortedMonths.length,
              itemBuilder: (context, index) {
                final monthKey = sortedMonths[index];
                final parts = monthKey.split('/');
                final month = int.parse(parts[0]);
                final year = int.parse(parts[1]);
                final monthTodos = todos.where((todo) => 
                  todo.createdAt.month == month && todo.createdAt.year == year
                ).toList();
                
                final monthName = app_date_utils.AppDateUtils.getMonthName(month);
                final completedCount = monthTodos.where((t) => t.status == TaskStatus.completed).length;
                final totalCount = monthTodos.length;
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.calendar_month, size: 32),
                    title: Text(
                      '$monthName $year',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '$totalCount tareas • $completedCount/$totalCount completadas',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.of(context).pop();
                      _showDaysInMonthDialog(context, month, year);
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _showDaysInMonthDialog(BuildContext context, int month, int year) {
    final days = <int>{};
    for (Todo todo in todos) {
      if (todo.createdAt.month == month && todo.createdAt.year == year) {
        days.add(todo.createdAt.day);
      }
    }
    
    final sortedDays = days.toList()..sort((a, b) => b.compareTo(a));
    final monthName = app_date_utils.AppDateUtils.getMonthName(month);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            title: Text('Días de $monthName $year'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).pop(),
            ),
            backgroundColor: Theme.of(context).colorScheme.surface,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView.builder(
              itemCount: sortedDays.length,
              itemBuilder: (context, index) {
                final day = sortedDays[index];
                final dayTodos = todos.where((todo) => 
                  todo.createdAt.day == day && 
                  todo.createdAt.month == month && 
                  todo.createdAt.year == year
                ).toList();
                
                final completedCount = dayTodos.where((t) => t.status == TaskStatus.completed).length;
                final totalCount = dayTodos.length;
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ExpansionTile(
                    title: Text(
                      '$day de $monthName',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '$totalCount tareas • $completedCount/$totalCount completadas',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    children: dayTodos.map((todo) => _buildHistoryTodoItem(todo)).toList(),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryTodoItem(Todo todo) {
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
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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