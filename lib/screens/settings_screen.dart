import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../models/default_task.dart';
import 'default_tasks_screen.dart';
import 'history_screen.dart';
import 'stats_screen.dart';
import 'monthly_report_screen.dart';
import 'notification_settings_screen.dart';
import 'theme_settings_screen.dart';
import '../widgets/app_icon_widget.dart';

class SettingsScreen extends StatelessWidget {
  final List<Todo> todos;
  final List<DefaultTask> defaultTasks;

  const SettingsScreen({
    super.key,
    required this.todos,
    required this.defaultTasks,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.task_alt, size: 32),
                      title: const Text(
                        'Tareas Predeterminadas',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Configurar tareas automáticas que se generan diariamente',
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => DefaultTasksScreen(
                              defaultTasks: defaultTasks,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.history, size: 32),
                      title: const Text(
                        'Historial Completo',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Ver historial detallado de todas las tareas',
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => HistoryScreen(todos: todos),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.analytics, size: 32),
                      title: const Text(
                        'Estadísticas Generales',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Ver estadísticas de todas las categorías',
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => StatsScreen(todos: todos),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.notifications, size: 32),
                      title: const Text(
                        'Notificaciones',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Configurar notificaciones de tareas',
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const NotificationSettingsScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.palette, size: 32),
                      title: const Text(
                        'Tema',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Configurar modo claro, oscuro o sistema',
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ThemeSettingsScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.assessment, size: 32),
                      title: const Text(
                        'Reporte Mensual',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Ver resumen detallado del mes actual',
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => MonthlyReportScreen(todos: todos),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  // App Icon Section
                  Center(
                    child: Column(
                      children: [
                        const AppIconWidget(size: 100),
                        const SizedBox(height: 16),
                        Text(
                          'Mis Tareas',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Versión 1.0.0',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Organiza tu vida, una tarea a la vez',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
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
} 