import 'package:get/get.dart';
import '../models/task.dart';
import '../models/subtask.dart';
import '../services/hive_service.dart';

class TaskController extends GetxController {
  final RxList<Task> _tasks = <Task>[].obs;
  final RxList<Task> _todayTasks = <Task>[].obs;
  final RxInt _currentTabIndex = 0.obs;

  List<Task> get tasks => _tasks;
  List<Task> get todayTasks => _todayTasks;
  int get currentTabIndex => _currentTabIndex.value;

  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  // Load tasks from Hive
  void loadTasks() {
    _tasks.value = HiveService.getAllTasks();
    updateTodayTasks();
  }

  // Update today's tasks
  void updateTodayTasks() {
    _todayTasks.value = HiveService.getTodayTasks();
  }

  // Add new task
  Future<void> addTask(Task task) async {
    await HiveService.addTask(task);
    loadTasks();
  }

  // Update existing task
  Future<void> updateTask(Task task) async {
    await HiveService.updateTask(task);
    loadTasks();
  }

  // Delete task
  Future<void> deleteTask(Task task) async {
    await HiveService.deleteTask(task);
    loadTasks();
  }

  // Toggle task completion status
  Future<void> toggleTaskCompletion(Task task) async {
    task.isCompleted = !task.isCompleted;
    await HiveService.updateTask(task);
    loadTasks();
  }

  // Toggle subtask completion status
  Future<void> toggleSubtaskCompletion(Task task, Subtask subtask) async {
    subtask.status = subtask.status == SubtaskStatus.complete
        ? SubtaskStatus.incomplete
        : SubtaskStatus.complete;
    await HiveService.updateTask(task);
    loadTasks();
  }

  // Add subtask to task
  void addSubtask(Task task, String title) {
    task.subtasks.add(Subtask(title: title));
    update();
  }

  // Remove subtask from task
  void removeSubtask(Task task, Subtask subtask) {
    task.subtasks.remove(subtask);
    update();
  }

  // Change current tab
  void changeTab(int index) {
    _currentTabIndex.value = index;
  }

  // Get tasks for current tab
  List<Task> getCurrentTabTasks() {
    if (currentTabIndex == 0) {
      return _tasks.where((task) => !task.isCompleted).toList();
    } else {
      return _tasks.where((task) => task.isCompleted).toList();
    }
  }
}