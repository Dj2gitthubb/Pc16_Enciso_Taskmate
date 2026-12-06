import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskStorage {
  static const String _tasksKey = 'saved_tasks';

  static Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();

    final taskList = tasks.map((task) => task.toJson()).toList();

    await prefs.setString(
      _tasksKey,
      jsonEncode(taskList),
    );
  }

  static Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = prefs.getString(_tasksKey);

    if (savedData == null) {
      return [];
    }

    final List<dynamic> decodedData = jsonDecode(savedData);

    return decodedData.map((item) {
      return Task.fromJson(
        Map<String, dynamic>.from(item),
      );
    }).toList();
  }
}