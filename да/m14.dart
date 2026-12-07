import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: BatchDeleteScreen()));
class BatchDeleteScreen extends StatefulWidget {
  const BatchDeleteScreen({super.key});
  @override
  State<BatchDeleteScreen> createState() => _BatchDeleteScreenState();
}
class _BatchDeleteScreenState extends State<BatchDeleteScreen> {
  final List<int> _ids = [for (int i = 1; i <= 12; i++) i];
  final Set<int> _selected = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Выбрано: ${_selected.length}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => setState(() {
              _ids.removeWhere(_selected.contains);
              _selected.clear();
            }),
          ),
        ],
      ),
      body: ListView(
        children: [
          for (final id in _ids)
            SelectRow(key: ValueKey(id), id: id, onSelect: (v) => setState(() => v ? _selected.add(id) : _selected.remove(id))),
        ],
      ),
    );
  }
}
class SelectRow extends StatefulWidget {
  final int id;
  final void Function(bool) onSelect;
  const SelectRow({super.key, required this.id, required this.onSelect});
  @override
  State<SelectRow> createState() => _SelectRowState();
}
class _SelectRowState extends State<SelectRow> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: _checked,
      title: Text('Позиция ${widget.id}'),
      onChanged: (v) {
        setState(() => _checked = v ?? false);
        widget.onSelect(_checked);
      },
    );
  }
}
