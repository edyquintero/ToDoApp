
import 'enums.dart';

class Todo {
  String id;
  String title;
  bool isCompleted;
  DateTime createdAt;
  TaskCategory category;
  bool isDefault;
  TaskStatus status;
  DateTime? completedAt;
  DateTime? dueDate;

  Todo({
    required this.id,
    required this.title,
    this.isCompleted = false,
    required this.createdAt,
    required this.category,
    this.isDefault = false,
    this.status = TaskStatus.pending,
    this.completedAt,
    this.dueDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'category': category.index,
      'isDefault': isDefault,
      'status': status.index,
      'completedAt': completedAt?.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
    };
  }

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      title: json['title'],
      isCompleted: json['isCompleted'],
      createdAt: DateTime.parse(json['createdAt']),
      category: TaskCategory.values[json['category'] ?? 0],
      isDefault: json['isDefault'] ?? false,
      status: TaskStatus.values[json['status'] ?? 0],
      completedAt: json['completedAt'] != null ? DateTime.parse(json['completedAt']) : null,
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
    );
  }
} 