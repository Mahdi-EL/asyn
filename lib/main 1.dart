import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Todo Statique', home: TodoStaticPage());
  }
}

class TodoStaticPage extends StatelessWidget {
  // Liste statique de tâches à réaliser
  final List<String> todoItems = [
    'Acheter du lait',
    'Travailler sur le projet Flutter',
    'Faire du sport',
    'Lire un livre',
  ];

  TodoStaticPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo List (statique)')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: buildTodoItems(),
        ),
      ),
    );
  }

  // conversion de la liste de chaînes en une liste de widgets TodoItem
  List<Widget> buildTodoItems() {
    return [for (var item in todoItems) TodoItem(title: item)];
  }
}

// Widget représentant un élément de la liste de tâches
class TodoItem extends StatelessWidget {
  final String title;

  const TodoItem({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const SizedBox(width: 8),
            const Icon(Icons.check_box_outline_blank),
            const SizedBox(width: 8),
            Text(title),
          ],
        ),
      ),
    );
  }
}
