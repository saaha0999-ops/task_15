import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CounterForm()));
class CounterForm extends StatefulWidget {
  const CounterForm({super.key});
  @override
  State<CounterForm> createState() => _CounterFormState();
}
class _CounterFormState extends State<CounterForm> {
  final List<int> _ids = [1, 2];
  int _next = 3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Поля с счётчиком')),
      floatingActionButton: FloatingActionButton(onPressed: () => setState(() => _ids.insert(0, _next++)), child: const Icon(Icons.add)),
      body: ListView(children: [for (final id in _ids) LimitedField(key: ValueKey(id), id: id)]),
    );
  }
}
class LimitedField extends StatefulWidget {
  final int id;
  const LimitedField({super.key, required this.id});
  @override
  State<LimitedField> createState() => _LimitedFieldState();
}
class _LimitedFieldState extends State<LimitedField> {
  static const int _max = 50;
  final TextEditingController _controller = TextEditingController();
  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: TextField(
        controller: _controller,
        maxLength: _max,
        decoration: InputDecoration(labelText: 'Поле ${widget.id}', helperText: 'Осталось: ${_max - _controller.text.length}'),
      ),
    );
  }
}
