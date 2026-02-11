import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/time_entry_provider.dart';
import '../models/time_entry.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  final _time = TextEditingController();
  final _notes = TextEditingController();
  String? project;
  String? task;
  DateTime date = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TimeEntryProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Add Time Entry')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _time,
              decoration: const InputDecoration(labelText: 'Total Time'),
            ),
            DropdownButtonFormField(
              initialValue: project,
              items: provider.projects
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (v) => setState(() {
                project = v;
                task = null;
              }),
              decoration: const InputDecoration(labelText: 'Project'),
            ),
            DropdownButtonFormField<String>(
              initialValue: task,
              items: project == null
                  ? []
                  : provider.tasks[project]!
                      .map(
                        (t) => DropdownMenuItem<String>(
                          value: t,
                          child: Text(t),
                        ),
                      )
                      .toList(),
              onChanged: (String? v) {
                setState(() {
                  task = v;
                });
              },
              decoration: const InputDecoration(labelText: 'Task'),
            ),


            ElevatedButton(
              onPressed: () {
                provider.addEntry(
                  TimeEntry(
                    project: project!,
                    task: task!,
                    hours: double.parse(_time.text),
                    notes: _notes.text,
                    date: date,
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
