

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import '../models/task.dart';

class TaskProvider with ChangeNotifier{
  final LocalStorage storage;

  List<Task> _tasks = [];

  List <Task> get tasks => _tasks;

  TaskProvider(this.storage) {
    _loadTasksFromStorage();
  }

  void _loadTasksFromStorage() {
    var storageTasks = storage.getItem('tasks');
    if (storageTasks != null) {
      final List<dynamic> decoded = jsonDecode(storageTasks);
      _tasks = decoded.map((item) => Task.fromJson(Map<String, dynamic>.from(item)))
      .toList();
      notifyListeners();      
    }
  }

  void _saveTaskToStorage(){
    storage.setItem(
      'tasks', 
      jsonEncode(_tasks.map((e) => e.toJson()).toList()),
    );
  }

  void addTask(Task task) {
    int index = _tasks.indexWhere((p)=> p.id == task.id);

    if (index != -1) {
      _tasks[index] = task;
    } else {
      _tasks.add(task);
    }

    _saveTaskToStorage();
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((p)=> p.id == id);
    notifyListeners();
  }

}