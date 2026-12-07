import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: InsertTopScreen()));
class InsertTopScreen extends StatefulWidget {
  const InsertTopScreen({super.key});
  @override
  State<InsertTopScreen> createState() => _InsertTopScreenState();
}
class _InsertTopScreenState extends State<InsertTopScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<int> _ids = [3, 2, 1];
  int _next = 4;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Добавление в начало')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _ids.insert(0, _next++);
          _listKey.currentState!.insertItem(0, duration: const Duration(milliseconds: 400));
        },
        child: const Icon(Icons.add),
      ),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: _ids.length,
        itemBuilder: (context, i, animation) => SizeTransition(
          key: ValueKey(_ids[i]),
          sizeFactor: animation,
          child: CounterRow(id: _ids[i]),
        ),
      ),
    );
  }
}
class CounterRow extends StatefulWidget {
  final int id;
  const CounterRow({super.key, required this.id});
  @override
  State<CounterRow> createState() => _CounterRowState();
}
class _CounterRowState extends State<CounterRow> {
  int _n = 0;
  @override
  Widget build(BuildContext context) {
    return ListTile(title: Text('Элемент ${widget.id}: $_n'), trailing: IconButton(icon: const Icon(Icons.add), onPressed: () => setState(() => _n++)));
  }
}
