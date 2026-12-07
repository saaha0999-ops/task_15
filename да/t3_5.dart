import 'package:flutter/material.dart';
final ValueNotifier<String> lastError = ValueNotifier<String>('Ошибок нет');
void main() {
  FlutterError.onError = (details) {
    lastError.value = details.exceptionAsString();
    FlutterError.presentError(details);
  };
  runApp(const MaterialApp(home: DuplicateKeyScreen()));
}
class DuplicateKeyScreen extends StatefulWidget {
  const DuplicateKeyScreen({super.key});
  @override
  State<DuplicateKeyScreen> createState() => _DuplicateKeyScreenState();
}
class _DuplicateKeyScreenState extends State<DuplicateKeyScreen> {
  final GlobalKey _sharedKey = GlobalKey();
  bool _duplicate = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Дублирование GlobalKey')),
      body: Column(
        children: [
          ElevatedButton(onPressed: () => setState(() => _duplicate = true), child: const Text('Создать дубликат')),
          ValueListenableBuilder<String>(valueListenable: lastError, builder: (context, value, _) => Text(value, maxLines: 6)),
          if (_duplicate) ...[
            Container(key: _sharedKey, height: 40, color: Colors.red),
            Container(key: _sharedKey, height: 40, color: Colors.blue),
          ],
        ],
      ),
    );
  }
}
