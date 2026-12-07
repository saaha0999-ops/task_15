import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: NoKeyScreen()));
class NoKeyScreen extends StatefulWidget {
  const NoKeyScreen({super.key});
  @override
  State<NoKeyScreen> createState() => _NoKeyScreenState();
}
class _NoKeyScreenState extends State<NoKeyScreen> {
  final List<String> _titles = ['Купить молоко', 'Сдать лабораторную работу', 'Запустить сборку проекта'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Баг без ключей')),
      body: Column(
        children: [
          for (int i = 0; i < _titles.length; i++)
            CheckTile(title: _titles[i], onDelete: () => setState(() => _titles.removeAt(i))),
        ],
      ),
    );
  }
}
class CheckTile extends StatefulWidget {
  final String title;
  final VoidCallback onDelete;
  const CheckTile({super.key, required this.title, required this.onDelete});
  @override
  State<CheckTile> createState() => _CheckTileState();
}
class _CheckTileState extends State<CheckTile> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(value: _checked, onChanged: (v) => setState(() => _checked = v ?? false)),
      title: Text(widget.title),
      trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: widget.onDelete),
    );
  }
}
