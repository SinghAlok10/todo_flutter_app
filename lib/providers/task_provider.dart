import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  final String baseUrl =
      "https://todoapp-81b80-default-rtdb.firebaseio.com/";

  Future<void> fetchTasks() async {
    final response = await http.get(Uri.parse("$baseUrl.json"));

    final data = json.decode(response.body);

    if (data == null) {
      _tasks = [];
      notifyListeners();
      return;
    }

    final Map<String, dynamic> extractedData = data;

    _tasks = extractedData.entries
        .map((e) => Task.fromJson(e.key, e.value))
        .toList();

    notifyListeners();
  }

  Future<void> addTask(String title) async {
    final response = await http.post(
      Uri.parse("$baseUrl.json"),
      body: json.encode({
        "title": title,
        "isCompleted": false,
      }),
    );

    final id = json.decode(response.body)["name"];

    final newTask = Task(
      id: id,
      title: title,
      isCompleted: false,
    );

    _tasks.add(newTask);

    notifyListeners();
  }

  Future<void> deleteTask(String id) async {
    await http.delete(Uri.parse("$baseUrl/$id.json"));

    _tasks.removeWhere((task) => task.id == id);

    notifyListeners();
  }

  Future<void> toggleTask(Task task) async {
    task.isCompleted = !task.isCompleted;

    await http.patch(
      Uri.parse("$baseUrl/${task.id}.json"),
      body: json.encode({
        "isCompleted": task.isCompleted,
      }),
    );

    notifyListeners();
  }
}