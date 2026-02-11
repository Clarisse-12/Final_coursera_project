import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'add_entry_screen.dart';
import 'project_screen.dart';
import 'task_screen.dart';
import '../providers/time_entry_provider.dart';
import 'package:intl/intl.dart';
import 'package:collection/collection.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TimeEntryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Time Tracker'),
        bottom: TabBar(
          controller: _tab,
          tabs: const [
            Tab(text: 'Entries'),
            Tab(text: 'Projects'),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Menu')),
            ListTile(
              title: const Text('Projects'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProjectScreen()),
              ),
            ),
            ListTile(
              title: const Text('Tasks'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TaskScreen()),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEntryScreen()),
        ),
        child: const Icon(Icons.add),
      ),
      body: TabBarView(
        controller: _tab,
        children: [
          provider.entries.isEmpty
              ? const Center(
                  child: Text(
                    'No time entries yet\nTap + to add your first entry',
                    textAlign: TextAlign.center,
                  ),
                )
              : ListView.builder(
                  itemCount: provider.entries.length,
                  itemBuilder: (context, index) {
                    final e = provider.entries[index];
                    return Dismissible(
                      key: Key('$index'),
                      onDismissed: (_) => provider.deleteEntry(index),
                      background: Container(color: Colors.red),
                      child: ListTile(
                        title: Text('${e.project} - ${e.task}'),
                        subtitle: Text(
                          '${e.hours} hrs • ${DateFormat.yMMMd().format(e.date)}',
                        ),
                      ),
                    );
                  },
                ),
          ListView(
            children: groupBy(provider.entries, (e) => e.project)
                .entries
                .map(
                  (group) => ExpansionTile(
                    title: Text(group.key),
                    children: group.value
                        .map(
                          (e) => ListTile(
                            title: Text(e.task),
                            trailing: Text('${e.hours} hrs'),
                          ),
                        )
                        .toList(),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
