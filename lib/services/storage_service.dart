import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo.dart';
import '../models/default_task.dart';

class StorageService {
  static const String _todosKey = 'todos';
  static const String _defaultTasksKey = 'default_tasks';
  static const String _lastDefaultDateKey = 'last_default_date';

  // Guardar tareas
  static Future<void> saveTodos(List<Todo> todos) async {
    final prefs = await SharedPreferences.getInstance();
    final todosJson = todos
        .map((todo) => jsonEncode(todo.toJson()))
        .toList();
    await prefs.setStringList(_todosKey, todosJson);
  }

  // Cargar tareas
  static Future<List<Todo>> loadTodos() async {
    final prefs = await SharedPreferences.getInstance();
    final todosJson = prefs.getStringList(_todosKey) ?? [];
    return todosJson
        .map((json) => Todo.fromJson(jsonDecode(json)))
        .toList();
  }

  // Guardar tareas por defecto
  static Future<void> saveDefaultTasks(List<DefaultTask> defaultTasks) async {
    final prefs = await SharedPreferences.getInstance();
    final defaultTasksJson = defaultTasks
        .map((task) => jsonEncode(task.toJson()))
        .toList();
    await prefs.setStringList(_defaultTasksKey, defaultTasksJson);
  }

  // Cargar tareas por defecto
  static Future<List<DefaultTask>> loadDefaultTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final defaultTasksJson = prefs.getStringList(_defaultTasksKey) ?? [];
    return defaultTasksJson
        .map((json) => DefaultTask.fromJson(jsonDecode(json)))
        .toList();
  }

  // Guardar fecha de última tarea por defecto
  static Future<void> saveLastDefaultDate(String date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastDefaultDateKey, date);
  }

  // Obtener fecha de última tarea por defecto
  static Future<String?> getLastDefaultDate() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastDefaultDateKey);
  }

  // Limpiar todos los datos
  static Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // Guardar configuración de notificación
  static Future<void> saveNotificationSetting(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notification_$key', value);
  }

  // Obtener configuración de notificación
  static Future<bool> getNotificationSetting(String key, bool defaultValue) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('notification_$key') ?? defaultValue;
  }
} 