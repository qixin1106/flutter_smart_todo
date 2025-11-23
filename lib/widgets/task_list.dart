import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/task.dart';
import '../controllers/task_controller.dart';
import 'task_card.dart';

class TaskList extends StatelessWidget {
  final TaskController taskController = Get.find<TaskController>();

  TaskList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final tasks = taskController.getCurrentTabTasks();
      
      if (tasks.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                taskController.currentTabIndex == 0
                    ? Icons.check_circle_outline
                    : Icons.check_circle,
                size: 80,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                taskController.currentTabIndex == 0
                    ? '暂无进行中的任务'
                    : '暂无已完成的任务',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.only(bottom: 80),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return TaskCard(task: task);
        },
      );
    });
  }
}