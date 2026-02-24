import 'package:flutter/material.dart';

class TaskData {
  final String title;
  final String category;
  final String dueDate;
  final Color categoryColor;
  final String priority;
  final String description;
  final bool isCompleted;

  TaskData({
    required this.title,
    required this.category,
    required this.dueDate,
    required this.categoryColor,
    this.priority = 'Medium',
    this.description = '',
    this.isCompleted = false,
  });

  TaskData copyWith({
    String? title,
    String? category,
    String? dueDate,
    Color? categoryColor,
    String? priority,
    String? description,
    bool? isCompleted,
  }) {
    return TaskData(
      title: title ?? this.title,
      category: category ?? this.category,
      dueDate: dueDate ?? this.dueDate,
      categoryColor: categoryColor ?? this.categoryColor,
      priority: priority ?? this.priority,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
