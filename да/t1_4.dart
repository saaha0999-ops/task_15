import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FilterScreen()));
class Task {
  final String id;
  final String title;
  const Task(this.id, this.title);
}
class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});
  @override
  State<FilterScreen> createState() => _FilterScreenState();
}
class _FilterScreenState extends State<FilterScreen> {
  final List<Task> _all = const [
    Task('1', 'Купить молоко'),
    Task('2', 'Купить хлеб'),
    Task('3', 'Сдать лабораторную работу'),
    Task('4', 'Запустить сборку проекта'),
    Task('5', 'Позвонить маме'),
  ];
  String _query = '';
  @override
  Widget build(BuildContext context) {
    final shown = _all.where((t) => t.title.toLowerCase().contains(_query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Фильтрация')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Поиск'),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: ListView(children: [for (final t in shown) FilterTile(key: ValueKey(t.id), task: t)]),
          ),
        ],
      ),
    );
  }
}
class FilterTile extends StatefulWidget {
  final Task task;
  const FilterTile({super.key, required this.task});
  @override
  State<FilterTile> createState() => _FilterTileState();
}
class _FilterTileState extends State<FilterTile> {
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
