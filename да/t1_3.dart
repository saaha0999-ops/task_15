import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ReorderScreen()));
class ReorderScreen extends StatefulWidget {
  const ReorderScreen({super.key});
  @override
  State<ReorderScreen> createState() => _ReorderScreenState();
}
class _ReorderScreenState extends State<ReorderScreen> {
  final List<int> _ids = [1, 2, 3, 4, 5];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ReorderableListView')),
      body: ReorderableListView(
        onReorder: (oldIndex, newIndex) {
          setState(() {
            if (newIndex > oldIndex) newIndex -= 1;
            _ids.insert(newIndex, _ids.removeAt(oldIndex));
          });
        },
        children: [for (final id in _ids) ClickRow(key: ValueKey(id), id: id)],
      ),
    );
  }
}
class ClickRow extends StatefulWidget {
  final int id;
  const ClickRow({super.key, required this.id});
  @override
  State<ClickRow> createState() => _ClickRowState();
}
class _ClickRowState extends State<ClickRow> {
  int _clicks = 0;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('Пункт ${widget.id}'),
      subtitle: Text('Нажатий: $_clicks'),
      trailing: IconButton(icon: const Icon(Icons.add), onPressed: () => setState(() => _clicks++)),
    );
  }
}
