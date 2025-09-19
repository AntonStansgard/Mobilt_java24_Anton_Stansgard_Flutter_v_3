import 'package:flutter/material.dart';
import 'pages/todo_page.dart';
import 'pages/calendar_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo Kalender',
      debugShowCheckedModeBanner: false, // tar bort debug-banner
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true, // modern design
      ),
      initialRoute: '/', // Startar på TodoPage
      routes: {
        '/': (context) => const TodoPage(),
        '/calendar': (context) => const CalendarPage(),
      },
    );
  }
}
