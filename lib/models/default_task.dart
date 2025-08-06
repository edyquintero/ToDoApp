
import 'enums.dart';

class DefaultTask {
  String id;
  String title;
  TaskCategory category;
  bool isEnabled;

  DefaultTask({
    required this.id,
    required this.title,
    required this.category,
    this.isEnabled = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category.index,
      'isEnabled': isEnabled,
    };
  }

  factory DefaultTask.fromJson(Map<String, dynamic> json) {
    return DefaultTask(
      id: json['id'],
      title: json['title'],
      category: TaskCategory.values[json['category'] ?? 0],
      isEnabled: json['isEnabled'] ?? true,
    );
  }
} 