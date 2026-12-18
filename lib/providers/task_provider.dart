import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<TaskModel> _tasks = [];

  List<TaskModel> get tasks => List.unmodifiable(_tasks);

  int get completedCount => _tasks.where((task) => task.isCompleted).length;

  void addTask(String title) {
    if (title.trim().isEmpty) return;

    _tasks.add(TaskModel(title: title.trim()));

    notifyListeners();
  }

  void deleteTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }

  void toggleTask(int index) {
    _tasks[index].isCompleted = !_tasks[index].isCompleted;

    notifyListeners();
  }
}
