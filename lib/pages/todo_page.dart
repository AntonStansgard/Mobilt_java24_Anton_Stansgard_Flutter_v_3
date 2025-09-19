import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController _controller = TextEditingController();
  String _selectedDay = 'Mån';
  final List<String> _days = ['Mån', 'Tis', 'Ons', 'Tors', 'Fre', 'Lör', 'Sön'];

  Future<void> _saveTask() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    await StorageService.addTask(text, _selectedDay);

    // Rensar textfältet efter sparad uppgift
    _controller.clear();

    // Navigerar till kalendern
    if (mounted) Navigator.pushNamed(context, '/calendar');
  }

  void _goToCalendar() {
    Navigator.pushNamed(context, '/calendar');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lägg till aktivitet")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Knapp för att visa kalendern
            ElevatedButton.icon(
              onPressed: _goToCalendar,
              icon: const Icon(Icons.calendar_today),
              label: const Text("Visa kalender"),
            ),
            const SizedBox(height: 20),

            // Logga/bild på hemsidan
            Image.asset("assets/images/logo.png", height: 100),
            const SizedBox(height: 20),

            // Textfält för att skriva aktivitet
            TextFormField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Skriv aktivitet",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // Dropdown-meny för veckodagar
            DropdownButton<String>(
              value: _selectedDay,
              items: _days
                  .map((day) => DropdownMenuItem(
                value: day,
                child: Text(day),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() => _selectedDay = value!);
              },
            ),
            const SizedBox(height: 20),

            // Spara-knapp
            ElevatedButton.icon(
              onPressed: _saveTask,
              icon: const Icon(Icons.save),
              label: const Text("Spara aktivitet"),
            ),
          ],
        ),
      ),
    );
  }
}
