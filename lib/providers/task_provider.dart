import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];
  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  List<Task> get allTasks => _tasks;

  // Get tasks for the selected date
  List<Task> get tasksForSelectedDate {
    return _tasks.where((task) {
      return task.date.year == _selectedDate.year &&
          task.date.month == _selectedDate.month &&
          task.date.day == _selectedDate.day;
    }).toList();
  }

  // Get tasks for a specific date
  List<Task> getTasksForDate(DateTime date) {
    return _tasks.where((task) {
      return task.date.year == date.year &&
          task.date.month == date.month &&
          task.date.day == date.day;
    }).toList();
  }

  // Set the selected date
  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  // Add a new task
  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  // Update an existing task
  void updateTask(String id, {String? title, String? description, bool? isCompleted}) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      if (title != null) _tasks[index].title = title;
      if (description != null) _tasks[index].description = description;
      if (isCompleted != null) _tasks[index].isCompleted = isCompleted;
      notifyListeners();
    }
  }

  // Delete a task
  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  // Toggle task completion
  void toggleTaskCompletion(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
      notifyListeners();
    }
  }

  // Get task by ID
  Task? getTaskById(String id) {
    try {
      return _tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  // Check if a date has tasks
  bool hasTasksOnDate(DateTime date) {
    return _tasks.any((task) {
      return task.date.year == date.year &&
          task.date.month == date.month &&
          task.date.day == date.day;
    });
  }

  // Get task count for a specific date
  int getTaskCountForDate(DateTime date) {
    return getTasksForDate(date).length;
  }
}
