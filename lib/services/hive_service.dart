import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';
import '../models/subtask.dart';

class HiveService {
  static const String _taskBoxName = 'tasks';
  static const String _subtaskBoxName = 'subtasks';

  // Initialize Hive
  static Future<void> initHive() async {
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(SubtaskAdapter());
    Hive.registerAdapter(SubtaskStatusAdapter());
    Hive.registerAdapter(TaskAdapter());
    Hive.registerAdapter(TaskPriorityAdapter());

    // Open boxes
    await Hive.openBox<Task>(_taskBoxName);
    await Hive.openBox<Subtask>(_subtaskBoxName);
  }

  // Get task box
  static Box<Task> getTaskBox() {
    return Hive.box<Task>(_taskBoxName);
  }

  // Get subtask box
  static Box<Subtask> getSubtaskBox() {
    return Hive.box<Subtask>(_subtaskBoxName);
  }

  // Add task
  static Future<Task> addTask(Task task) async {
    final box = getTaskBox();
    await box.add(task);
    return task;
  }

  // Update task
  static Future<void> updateTask(Task task) async {
    await task.save();
  }

  // Delete task
  static Future<void> deleteTask(Task task) async {
    await task.delete();
  }

  // Get all tasks
  static List<Task> getAllTasks() {
    final box = getTaskBox();
    return box.values.toList();
  }

  // Get incomplete tasks
  static List<Task> getIncompleteTasks() {
    final box = getTaskBox();
    return box.values.where((task) => !task.isCompleted).toList();
  }

  // Get completed tasks
  static List<Task> getCompletedTasks() {
    final box = getTaskBox();
    return box.values.where((task) => task.isCompleted).toList();
  }

  // Get today's tasks
  static List<Task> getTodayTasks() {
    final box = getTaskBox();
    return box.values
        .where((task) => !task.isCompleted && task.shouldShowInToday)
        .take(5)
        .toList();
  }
}