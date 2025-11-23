import 'package:hive/hive.dart';
import 'subtask.dart';

part 'task.g.dart';

@HiveType(typeId: 2)
enum TaskPriority {
  @HiveField(0)
  high,
  @HiveField(1)
  medium,
  @HiveField(2)
  low,
}

@HiveType(typeId: 3)
class Task extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  TaskPriority priority;

  @HiveField(2)
  DateTime? dueDate;

  @HiveField(3)
  List<Subtask> subtasks;

  @HiveField(4)
  bool isCompleted;

  @HiveField(5)
  DateTime createdAt;

  Task({
    required this.title,
    required this.priority,
    this.dueDate,
    List<Subtask>? subtasks,
    this.isCompleted = false,
  })  : subtasks = subtasks ?? [],
        createdAt = DateTime.now();

  // Get priority color
  Color get priorityColor {
    switch (priority) {
      case TaskPriority.high:
        return const Color(0xFFEF4444); // Red
      case TaskPriority.medium:
        return const Color(0xFFF59E0B); // Orange
      case TaskPriority.low:
        return const Color(0xFF10B981); // Green
    }
  }

  // Check if task is due today
  bool get isDueToday {
    if (dueDate == null) return false;
    final today = DateTime.now();
    return dueDate!.year == today.year &&
        dueDate!.month == today.month &&
        dueDate!.day == today.day;
  }

  // Check if task is high priority and due within 3 days
  bool get isHighPriorityDueSoon {
    if (priority != TaskPriority.high || dueDate == null) return false;
    final now = DateTime.now();
    final threeDaysFromNow = now.add(const Duration(days: 3));
    return dueDate!.isAfter(now.subtract(const Duration(days: 1))) &&
        dueDate!.isBefore(threeDaysFromNow);
  }

  // Check if task should be in today's todos
  bool get shouldShowInToday {
    return isDueToday || isHighPriorityDueSoon;
  }
}