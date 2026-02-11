import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/time_entry.dart';

class TimeEntryProvider extends ChangeNotifier {
  final List<TimeEntry> _entries = [];
  final List<String> projects = [];
  final Map<String, List<String>> tasks = {};

  List<TimeEntry> get entries => _entries;

  Future<void> loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('entries');
    if (data != null) {
      final decoded = jsonDecode(data) as List;
      _entries.clear();
      _entries.addAll(decoded.map((e) => TimeEntry.fromJson(e)));
    }
    notifyListeners();
  }

  Future<void> saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(
      'entries',
      jsonEncode(_entries.map((e) => e.toJson()).toList()),
    );
  }

  void addEntry(TimeEntry entry) {
    _entries.add(entry);
    saveToStorage();
    notifyListeners();
  }

  void deleteEntry(int index) {
    _entries.removeAt(index);
    saveToStorage();
    notifyListeners();
  }

  void addProject(String name) {
    projects.add(name);
    tasks[name] = [];
    notifyListeners();
  }

  void addTask(String project, String task) {
    tasks[project]?.add(task);
    notifyListeners();
  }
}
