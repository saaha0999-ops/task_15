import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ClearFieldScreen()));
class ClearFieldScreen extends StatefulWidget {
  const ClearFieldScreen({super.key});
  @override
  State<ClearFieldScreen> createState() => _ClearFieldScreenState();
}
class _ClearFieldScreenState extends State<ClearFieldScreen> {
  Key _fieldKey = UniqueKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Очистка TextField без контроллера')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(key: _fieldKey, decoration: const InputDecoration(labelText: 'Введите текст')),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: () => setState(() => _fieldKey = UniqueKey()), child: const Text('Очистить')),
          ],
        ),
      ),
    );
  }
}
