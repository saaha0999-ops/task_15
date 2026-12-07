import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ObjectKeyScreen()));
class Task {
  String title;
  Task(this.title);
}
class ObjectKeyScreen extends StatefulWidget {
  const ObjectKeyScreen({super.key});
  @override
  State<ObjectKeyScreen> createState() => _ObjectKeyScreenState();
}
class _ObjectKeyScreenState extends State<ObjectKeyScreen> {
  final List<Task> _tasks = [Task('Купить молоко'), Task('Сдать лабораторную работу'), Task('Запустить сборку проекта')];
  int _counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ObjectKey')),
      body: Column(
        children: [
          Wrap(
            spacing: 8,
            children: [
              ElevatedButton(
                onPressed: () => setState(() => _tasks.first.title = 'Изменено ${++_counter}'),
                child: const Text('Мутировать первую'),
              ),
              ElevatedButton(
                onPressed: () => setState(() => _tasks.removeAt(0)),
                child: const Text('Удалить первую'),
              ),
              ElevatedButton(
                onPressed: () => setState(() => _tasks.add(Task('Новая задача ${++_counter}'))),
                child: const Text('Добавить'),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              children: [for (final t in _tasks) TaskTile(key: ObjectKey(t), task: t)],
            ),
          ),
        ],
      ),
    );
  }
}
class TaskTile extends StatefulWidget {
  final Task task;
  const TaskTile({super.key, required this.task});
  @override
  State<TaskTile> createState() => _TaskTileState();
}
class _TaskTileState extends State<TaskTile> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: _checked,
      onChanged: (v) => setState(() => _checked = v ?? false),
      title: Text(widget.task.title),
    );
  }
}
