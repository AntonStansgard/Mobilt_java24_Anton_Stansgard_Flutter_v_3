import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  Map<String, List<Map<String, dynamic>>> _groupedTasks = {};

  final List<String> _daysOrder = ['Mån', 'Tis', 'Ons', 'Tors', 'Fre', 'Lör', 'Sön'];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final tasks = await StorageService.loadTasks();

    // Sorterar uppgifter och skriver ut rätt task på rätt dag
    final Map<String, List<Map<String, dynamic>>> grouped = {
      for (var day in _daysOrder) day: []
    };

    for (var task in tasks) {
      final String day = task['day'] ?? 'Mån';
      if (grouped.containsKey(day)) {
        grouped[day]!.add(task);
      }
    }

    setState(() {
      _groupedTasks = grouped;
    });
  }

  Future<void> _clearDayTasks(String day) async {
    await StorageService.clearDay(day);
    await _loadTasks();

    // Visar en liten snackbar som bekräftelse när användaren raderar tasks
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Alla aktiviteter för $day har rensats"),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalender")),
      body: _groupedTasks.isEmpty
          ? const Center(child: Text("Inga aktiviteter sparade ännu."))
          : ListView.builder(
        itemCount: _daysOrder.length,
        itemBuilder: (context, index) {
          final day = _daysOrder[index];
          final tasks = _groupedTasks[day] ?? [];

          return ExpansionTile(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  day,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (tasks.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.delete_forever, color: Colors.red),
                    tooltip: "Rensa alla aktiviteter",
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Rensa dagen?"),
                          content: Text("Vill du ta bort alla aktiviteter för $day?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text("Avbryt"),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              style: TextButton.styleFrom(foregroundColor: Colors.red),
                              child: const Text("Rensa"),
                            ),
                          ],
                        ),
                      );

                      if (confirm == true) {
                        _clearDayTasks(day);
                      }
                    },
                  ),
              ],
            ),
            children: tasks.isEmpty
                ? [
              const ListTile(
                title: Text("Inga aktiviteter denna dag."),
              )
            ]
                : tasks
                .map((task) => ListTile(
              title: Text(task['task'] ?? ""),
              trailing: task['done'] == true
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : null,
            ))
                .toList(),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pop(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
