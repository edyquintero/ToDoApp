import 'package:flutter/material.dart';
import '../models/enums.dart';
import '../utils/category_utils.dart';

class ProgressCard extends StatelessWidget {
  final TaskCategory category;
  final int completedCount;
  final int totalCount;
  final VoidCallback onTap;

  const ProgressCard({
    super.key,
    required this.category,
    required this.completedCount,
    required this.totalCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (totalCount == 0) return const SizedBox.shrink();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: CategoryUtils.getCategoryColor(category).withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: CategoryUtils.getCategoryColor(category).withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Progreso ${CategoryUtils.getCategoryTitle(category).split(' ')[1]}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: CategoryUtils.getCategoryColor(category),
                  ),
                ),
                Text(
                  '$completedCount/$totalCount',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: CategoryUtils.getCategoryColor(category),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: totalCount > 0 ? completedCount / totalCount : 0,
              backgroundColor: CategoryUtils.getCategoryColor(category).withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(
                CategoryUtils.getCategoryColor(category),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Toca para ver estadísticas detalladas',
              style: TextStyle(
                fontSize: 12,
                color: CategoryUtils.getCategoryColor(category).withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 