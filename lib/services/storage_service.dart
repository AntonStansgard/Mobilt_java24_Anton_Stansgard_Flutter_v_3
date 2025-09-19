import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';


class StorageService {
  // Nyckeln som används för att identifiera datan i SharedPreferences
  static const String _key = 'todo_list';


  // Returnerar en tom lista om inget är sparat och Hämtar listan med aktiviteter
  static Future<List<Map<String, dynamic>>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();

    // Hämta JSON-strängen som är sparad, kan vara null om inget finns
    final String? jsonString = prefs.getString(_key);
    if (jsonString == null) return [];

    try {
      final List<dynamic> decoded = json.decode(jsonString);


      print("DEBUG: Loaded raw data: $decoded");

      // Konvertera säkert till List<Map<String, dynamic>>
      return decoded
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    } catch (e) {
      print("ERROR: Failed to decode tasks: $e");
      return [];
    }
  }

  // Sparar hela listan av aktiviteter.
  static Future<void> saveTasks(List<Map<String, dynamic>> tasks) async {
    final prefs = await SharedPreferences.getInstance();

    // Gör om listan till JSON-sträng
    final String jsonString = json.encode(tasks);


    print("DEBUG: Saving data: $jsonString");

    // Sparar i SharedPreferences
    await prefs.setString(_key, jsonString);
  }

  //Lägger till en ny uppgift i listan och sparar igen.
  static Future<void> addTask(String task, String day) async {
    final tasks = await loadTasks();

    tasks.add({
      'task': task,
      'day': day,
      'done': false,
    });

    await saveTasks(tasks);
  }

  //Tar bort en uppgift från listan.
  static Future<void> deleteTask(int index) async {
    final tasks = await loadTasks();

    if (index >= 0 && index < tasks.length) {
      tasks.removeAt(index);
      await saveTasks(tasks);
    }
  }

  // Rensar alla aktiviteter för en specifik dag
  static Future<void> clearDay(String day) async {
    final tasks = await loadTasks();

    // Filtrerar bort alla tasks som matchar dagen
    tasks.removeWhere((task) => task['day'] == day);

    await saveTasks(tasks);
    print("DEBUG: Cleared all tasks for $day");
  }
}
