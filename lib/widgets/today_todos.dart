import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';
import '../controllers/task_controller.dart';

class TodayTodos extends StatelessWidget {
  final TaskController taskController = Get.find<TaskController>();

  TodayTodos({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (taskController.todayTasks.isEmpty) {
        return const SizedBox.shrink();
      }

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '今日待办',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('yyyy年MM月dd日').format(DateTime.now()),
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '${taskController.todayTasks.length} 条',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Task list
            Column(
              children: taskController.todayTasks.map((task) {
                return _buildTodayTaskItem(task, context);
              }).toList(),
            ),
            // Show more if there are more than 5 tasks
            if (taskController.todayTasks.length >= 5)
              Container(
                margin: const EdgeInsets.only(top: 12),
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    // Scroll to top or show all
                  },
                  child: const Text(
                    '查看更多',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }

  // Build today task item
  Widget _buildTodayTaskItem(Task task, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Priority indicator
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: task.priorityColor,
              borderRadius: BorderRadius.circular(2),
            ),
            margin: const EdgeInsets.only(right: 12),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (task.dueDate != null)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    child: Text(
                      task.isDueToday
                          ? '今天截止'
                          : '${_getDaysUntilDue(task.dueDate!)}天后截止',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                            color: Colors.white.withOpacity(0.8),
                          ),
                    ),
                  ),
              ],
            ),
          ),
          // Checkbox
          Checkbox(
            value: task.isCompleted,
            onChanged: (value) {
              taskController.toggleTaskCompletion(task);
            },
            activeColor: Colors.white,
            checkColor: const Color(0xFF6366F1),
            side: const BorderSide(color: Colors.white, width: 2),
          ),
        ],
      ),
    );
  }

  // Get days until due
  int _getDaysUntilDue(DateTime dueDate) {
    final today = DateTime.now();
    final difference = dueDate.difference(today);
    return difference.inDays + 1;
  }
}