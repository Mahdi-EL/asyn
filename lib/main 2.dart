import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Todo Dynamique', home: TodoDynamicPage());
  }
}

class Todo {
  String title;
  bool done;

  Todo(this.title, {this.done = false});
}

class TodoDynamicPage extends StatefulWidget {
  const TodoDynamicPage({super.key});

  @override
  State<TodoDynamicPage> createState() => _TodoDynamicPageState();
}

class _TodoDynamicPageState extends State<TodoDynamicPage> {
  final List<Todo> todoItems = [
    Todo('Acheter du lait'),
    Todo('Travailler sur le projet Flutter'),
  ];

  final TextEditingController controller = TextEditingController();

  void addTodo() {
    if (controller.text.trim().isEmpty) return;

    setState(() {
      todoItems.add(Todo(controller.text.trim()));
    });

    controller.clear();
    Navigator.pop(context);
  }

  void toggleTodo(int index, bool? value) {
    setState(() {
      todoItems[index].done = value ?? false;
    });
  }

  void showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Nouvelle tâche"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "Entrer la tâche",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: addTodo,
            child: const Text("Ajouter"),
          ),
        ],
      ),
    );
  }

  List<Widget> buildTodoItems() {
    return [
      for (int i = 0; i < todoItems.length; i++)
        TodoItem(
          todo: todoItems[i],
          onChanged: (value) => toggleTodo(i, value),
        )
    ];
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo List (dynamique)')),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: buildTodoItems(),
        ),
      ),
    );
  }
}

class TodoItem extends StatelessWidget {
  final Todo todo;
  final ValueChanged<bool?> onChanged;

  const TodoItem({
    super.key,
    required this.todo,
    required this.onChanged,
  });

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
            Checkbox(
              value: todo.done,
              onChanged: onChanged,
            ),
            const SizedBox(width: 8),
            Text(
              todo.title,
              style: TextStyle(
                decoration:
                todo.done ? TextDecoration.lineThrough : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}