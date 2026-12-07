import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: KanbanScreen()));
class Task {
  final int id;
  final String title;
  int likes = 0;
  Task(this.id, this.title);
}
class KanbanScreen extends StatefulWidget {
  const KanbanScreen({super.key});
  @override
  State<KanbanScreen> createState() => _KanbanScreenState();
}
class _KanbanScreenState extends State<KanbanScreen> {
  final List<Task> _doing = [Task(1, 'Дизайн'), Task(2, 'Вёрстка'), Task(3, 'Тесты')];
  final List<Task> _done = [Task(4, 'Анализ')];
  void _move(Task t, List<Task> to) {
    setState(() {
      _doing.remove(t);
      _done.remove(t);
      to.add(t);
    });
  }
  Widget _column(String title, List<Task> list) {
    return Expanded(
      child: DragTarget<Task>(
        onAcceptWithDetails: (d) => _move(d.data, list),
        builder: (context, candidates, rejected) => Container(
          margin: const EdgeInsets.all(8),
          color: candidates.isEmpty ? Colors.grey.shade200 : Colors.green.shade100,
          child: Column(
            children: [
              Text(title, style: const TextStyle(fontSize: 18)),
              for (final t in list)
                LongPressDraggable<Task>(
                  key: ValueKey(t.id),
                  data: t,
                  feedback: Material(child: SizedBox(width: 140, child: Card(child: ListTile(title: Text(t.title))))),
                  childWhenDragging: const Opacity(opacity: 0.3, child: Card(child: ListTile(title: Text('...')))),
                  child: Card(
                    child: ListTile(
                      title: Text(t.title),
                      subtitle: Text('Лайков: ${t.likes}'),
                      onTap: () => setState(() => t.likes++),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Канбан')),
      body: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [_column('В работе', _doing), _column('Готово', _done)]),
    );
  }
}
