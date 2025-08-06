import 'package:flutter/material.dart';
import '../models/enums.dart';
import '../utils/category_utils.dart';

class CategorySelector extends StatelessWidget {
  final TaskCategory selectedCategory;
  final Function(TaskCategory) onCategoryChanged;

  const CategorySelector({
    super.key,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: TaskCategory.values.map((category) {
              final isSelected = category == selectedCategory;
              return GestureDetector(
                onTap: () => onCategoryChanged(category),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected 
                        ? CategoryUtils.getCategoryColor(category)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        CategoryUtils.getCategoryIcon(category),
                        color: isSelected 
                            ? Colors.white
                            : CategoryUtils.getCategoryColor(category),
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        CategoryUtils.getCategoryShortTitle(category),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isSelected 
                              ? Colors.white
                              : CategoryUtils.getCategoryColor(category),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
} 