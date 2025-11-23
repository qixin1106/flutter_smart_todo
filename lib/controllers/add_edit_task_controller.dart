import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../models/subtask.dart';
import '../controllers/task_controller.dart';

class AddEditTaskController extends GetxController {
  final TaskController _taskController = Get.find<TaskController>();
  final Rxn<Task> _editingTask = Rxn<Task>();
  final RxString _title = ''.obs;
  final Rx<TaskPriority> _priority = TaskPriority.medium.obs;
  final Rxn<DateTime> _dueDate = Rxn<DateTime>();
  final RxList<Subtask> _subtasks = <Subtask>[].obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Task? get editingTask => _editingTask.value;
  String get title => _title.value;
  TaskPriority get priority => _priority.value;
  DateTime? get dueDate => _dueDate.value;
  List<Subtask> get subtasks => _subtasks;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments != null && arguments is Task) {
      _editingTask.value = arguments;
      _title.value = arguments.title;
      _priority.value = arguments.priority;
      _dueDate.value = arguments.dueDate;
      _subtasks.value = List.from(arguments.subtasks);
    }
  }

  // Set title
  void setTitle(String value) {
    _title.value = value;
  }

  // Set priority
  void setPriority(TaskPriority value) {
    _priority.value = value;
  }

  // Set due date
  void setDueDate(DateTime? value) {
    _dueDate.value = value;
  }

  // Show date picker
  Future<void> showDatePickerDialog(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _dueDate.value ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF6366F1), // Indigo
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setDueDate(pickedDate);
    }
  }

  // Add subtask
  void addSubtask(String title) {
    if (title.isNotEmpty) {
      _subtasks.add(Subtask(title: title.trim()));
    }
  }

  // Remove subtask
  void removeSubtask(int index) {
    if (index >= 0 && index < _subtasks.length) {
      _subtasks.removeAt(index);
    }
  }

  // Update subtask title
  void updateSubtaskTitle(int index, String title) {
    if (index >= 0 && index < _subtasks.length) {
      _subtasks[index].title = title;
      update();
    }
  }

  // Save task
  Future<void> saveTask() async {
    if (!formKey.currentState!.validate()) return;

    if (editingTask != null) {
      // Update existing task
      editingTask!.title = _title.value;
      editingTask!.priority = _priority.value;
      editingTask!.dueDate = _dueDate.value;
      editingTask!.subtasks = _subtasks;
      await _taskController.updateTask(editingTask!);
    } else {
      // Create new task
      final task = Task(
        title: _title.value,
        priority: _priority.value,
        dueDate: _dueDate.value,
        subtasks: _subtasks,
      );
      await _taskController.addTask(task);
    }

    Get.back();
  }
}