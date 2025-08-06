import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../models/enums.dart';
import '../utils/category_utils.dart';
import '../utils/date_utils.dart' as app_date_utils;

class TodoItem extends StatelessWidget {
  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TodoItem({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor = Colors.grey;
    IconData statusIcon = Icons.radio_button_unchecked;
    
    switch (todo.status) {
      case TaskStatus.pending:
        statusColor = CategoryUtils.getCategoryColor(todo.category);
        statusIcon = Icons.radio_button_unchecked;
        break;
      case TaskStatus.completed:
        statusColor = CategoryUtils.getCategoryColor(todo.category);
        statusIcon = Icons.check_circle;
        break;
      case TaskStatus.notCompleted:
        statusColor = Colors.red;
        statusIcon = Icons.cancel;
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: todo.isDefault 
              ? CategoryUtils.getCategoryColor(todo.category).withOpacity(0.2)
              : Colors.transparent,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: GestureDetector(
          onTap: onToggle,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 24,
            height: 24,
            child: Icon(
              statusIcon,
              color: statusColor,
              size: 24,
            ),
          ),
        ),
        title: Text(
          todo.title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: todo.status == TaskStatus.completed
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: todo.status == TaskStatus.completed
                ? Theme.of(context).colorScheme.onSurface.withOpacity(0.6)
                : Theme.of(context).colorScheme.onSurface,
          ),
        ),
        subtitle: Row(
          children: [
            Text(
              'Creada el ${app_date_utils.AppDateUtils.formatDate(todo.createdAt)}',
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
              ),
            ),
            if (todo.isDefault) ...[
              const SizedBox(width: 8),
              Container(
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
          ],
        ),
        trailing: IconButton(
          onPressed: onDelete,
          icon: Icon(
            Icons.delete_outline,
            color: Theme.of(context).colorScheme.error,
          ),
        ),
      ),
    );
  }
} 