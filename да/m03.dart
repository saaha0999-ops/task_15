import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ContactsForm()));
class ContactsForm extends StatefulWidget {
  const ContactsForm({super.key});
  @override
  State<ContactsForm> createState() => _ContactsFormState();
}
class _ContactsFormState extends State<ContactsForm> {
  final List<int> _ids = [1, 2, 3];
  int _next = 4;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Контакты')),
      floatingActionButton: FloatingActionButton(onPressed: () => setState(() => _ids.add(_next++)), child: const Icon(Icons.add)),
      body: ListView(
        children: [for (final id in _ids) PhoneRow(key: ValueKey(id), id: id, onRemove: () => setState(() => _ids.remove(id)))],
      ),
    );
  }
}
class PhoneRow extends StatefulWidget {
  final int id;
  final VoidCallback onRemove;
  const PhoneRow({super.key, required this.id, required this.onRemove});
  @override
  State<PhoneRow> createState() => _PhoneRowState();
}
class _PhoneRowState extends State<PhoneRow> {
  final TextEditingController _controller = TextEditingController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  String _mask(String digits) {
    final d = digits.replaceAll(RegExp(r'\D'), '');
    final b = StringBuffer();
    for (int i = 0; i < d.length && i < 11; i++) {
      if (i == 1) b.write(' (');
      if (i == 4) b.write(') ');
      if (i == 7 || i == 9) b.write('-');
      b.write(d[i]);
    }
    return b.toString();
  }
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: TextField(
        controller: _controller,
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(labelText: 'Телефон ${widget.id}'),
        onChanged: (v) {
          final m = _mask(v);
          if (m != v) {
            _controller.value = TextEditingValue(text: m, selection: TextSelection.collapsed(offset: m.length));
          }
        },
      ),
      trailing: IconButton(icon: const Icon(Icons.close), onPressed: widget.onRemove),
    );
  }
}
