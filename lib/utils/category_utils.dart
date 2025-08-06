import 'package:flutter/material.dart';
import '../models/enums.dart';

class CategoryUtils {
  static String getCategoryTitle(TaskCategory category) {
    switch (category) {
      case TaskCategory.daily:
        return '📅 Tareas Diarias';
      case TaskCategory.weekly:
        return '📊 Tareas Semanales';
      case TaskCategory.monthly:
        return '📈 Tareas Mensuales';
      case TaskCategory.future:
        return '🚀 Tareas Futuras';
    }
  }

  static String getCategoryShortTitle(TaskCategory category) {
    switch (category) {
      case TaskCategory.daily:
        return 'Día';
      case TaskCategory.weekly:
        return 'Semana';
      case TaskCategory.monthly:
        return 'Mes';
      case TaskCategory.future:
        return 'Futuro';
    }
  }

  static Color getCategoryColor(TaskCategory category) {
    switch (category) {
      case TaskCategory.daily:
        return const Color(0xFF6750A4);
      case TaskCategory.weekly:
        return const Color(0xFF1976D2);
      case TaskCategory.monthly:
        return const Color(0xFF388E3C);
      case TaskCategory.future:
        return const Color(0xFFFF6F00);
    }
  }

  static IconData getCategoryIcon(TaskCategory category) {
    switch (category) {
      case TaskCategory.daily:
        return Icons.today;
      case TaskCategory.weekly:
        return Icons.view_week;
      case TaskCategory.monthly:
        return Icons.calendar_month;
      case TaskCategory.future:
        return Icons.rocket_launch;
    }
  }

  static DateTime getDueDate(TaskCategory category) {
    final now = DateTime.now();
    switch (category) {
      case TaskCategory.daily:
        return DateTime(now.year, now.month, now.day, 23, 59, 59);
      case TaskCategory.weekly:
        final daysUntilEndOfWeek = 7 - now.weekday;
        return DateTime(now.year, now.month, now.day + daysUntilEndOfWeek, 23, 59, 59);
      case TaskCategory.monthly:
        final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
        return DateTime(now.year, now.month, daysInMonth, 23, 59, 59);
      case TaskCategory.future:
        return DateTime(now.year + 1, now.month, now.day, 23, 59, 59);
    }
  }
} 