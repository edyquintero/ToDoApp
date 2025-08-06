import '../models/todo.dart';
import '../models/default_task.dart';
import '../models/enums.dart';
import '../utils/category_utils.dart';
import 'storage_service.dart';

class TaskService {
  // Tareas por defecto iniciales
  static final List<DefaultTask> _initialDefaultTasks = [
    DefaultTask(id: '5', title: '📝 Revisar agenda del día', category: TaskCategory.daily),
    DefaultTask(id: '1', title: '🌅 Hacer ejercicio matutino', category: TaskCategory.daily),
    DefaultTask(id: '2', title: '📚 Leer 30 minutos', category: TaskCategory.daily),
    DefaultTask(id: '3', title: '💧 Beber 8 vasos de agua', category: TaskCategory.daily),
    DefaultTask(id: '8', title: '🌙 Preparar ropa para mañana', category: TaskCategory.daily),
    DefaultTask(id: '9', title: '📊 Revisar metas semanales', category: TaskCategory.weekly),
    DefaultTask(id: '10', title: '🏠 Limpiar casa', category: TaskCategory.weekly),
    DefaultTask(id: '11', title: '🛒 Hacer compras', category: TaskCategory.weekly),
    DefaultTask(id: '13', title: '🎯 Revisar objetivos mensuales', category: TaskCategory.monthly),
    DefaultTask(id: '14', title: '📅 Planificar próximo mes', category: TaskCategory.monthly),
  ];

  // Cargar datos iniciales
  static Future<Map<String, dynamic>> loadInitialData() async {
    List<DefaultTask> defaultTasks = [];
    List<Todo> todos = [];

    // Cargar tareas por defecto
    final savedDefaultTasks = await StorageService.loadDefaultTasks();
    if (savedDefaultTasks.isEmpty) {
      // Primera vez: usar tareas iniciales
      defaultTasks = List.from(_initialDefaultTasks);
      await StorageService.saveDefaultTasks(defaultTasks);
    } else {
      defaultTasks = savedDefaultTasks;
    }

    // Cargar tareas
    List<Todo> loadedTodos = await StorageService.loadTodos();

    // Verificar si necesitamos agregar tareas por defecto del día
    final today = DateTime.now();
    final todayString = '${today.day}/${today.month}/${today.year}';
    final lastDefaultDate = await StorageService.getLastDefaultDate();
    
    if (lastDefaultDate != todayString) {
      // Agregar tareas por defecto habilitadas
      for (DefaultTask defaultTask in defaultTasks) {
        if (defaultTask.isEnabled) {
          loadedTodos.add(Todo(
            id: 'default_${DateTime.now().millisecondsSinceEpoch}_${defaultTask.id}',
            title: defaultTask.title,
            createdAt: DateTime.now(),
            category: defaultTask.category,
            isDefault: true,
            dueDate: CategoryUtils.getDueDate(defaultTask.category),
          ));
        }
      }
      
      // Marcar tareas del día anterior como no completadas
      _markPreviousTasksAsNotCompleted(loadedTodos);
      
      // Guardar la fecha actual
      await StorageService.saveLastDefaultDate(todayString);
    }

    todos = loadedTodos;
    await StorageService.saveTodos(todos);

    return {
      'todos': todos,
      'defaultTasks': defaultTasks,
    };
  }

  // Marcar tareas anteriores como no completadas
  static void _markPreviousTasksAsNotCompleted(List<Todo> todos) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    for (Todo todo in todos) {
      if (todo.createdAt.isBefore(yesterday) && 
          todo.status == TaskStatus.pending && 
          todo.isDefault) {
        todo.status = TaskStatus.notCompleted;
      }
    }
  }

  // Crear nueva tarea
  static Todo createTodo(String title, TaskCategory category) {
    return Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      createdAt: DateTime.now(),
      category: category,
      dueDate: CategoryUtils.getDueDate(category),
    );
  }

  // Cambiar estado de tarea
  static void toggleTodoStatus(Todo todo) {
    todo.isCompleted = !todo.isCompleted;
    todo.status = todo.isCompleted 
        ? TaskStatus.completed 
        : TaskStatus.pending;
    todo.completedAt = todo.isCompleted 
        ? DateTime.now() 
        : null;
  }

  // Obtener tareas por categoría
  static List<Todo> getTodosByCategory(List<Todo> todos, TaskCategory category) {
    return todos.where((todo) => todo.category == category).toList();
  }

  // Obtener estadísticas de tareas
  static Map<String, int> getTaskStats(List<Todo> todos, TaskCategory? category) {
    List<Todo> filteredTodos = category != null 
        ? getTodosByCategory(todos, category)
        : todos;

    return {
      'total': filteredTodos.length,
      'completed': filteredTodos.where((t) => t.status == TaskStatus.completed).length,
      'pending': filteredTodos.where((t) => t.status == TaskStatus.pending).length,
      'notCompleted': filteredTodos.where((t) => t.status == TaskStatus.notCompleted).length,
      'default': filteredTodos.where((t) => t.isDefault).length,
    };
  }
} 