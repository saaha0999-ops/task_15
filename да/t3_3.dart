import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: MoveCounterScreen()));
class MoveCounterScreen extends StatefulWidget {
  const MoveCounterScreen({super.key});
  @override
  State<MoveCounterScreen> createState() => _MoveCounterScreenState();
}
class _MoveCounterScreenState extends State<MoveCounterScreen> {
  final GlobalKey _counterKey = GlobalKey();
  bool _horizontal = true;
  @override
  Widget build(BuildContext context) {
    final counter = ClickCounter(key: _counterKey);
    return Scaffold(
      appBar: AppBar(title: const Text('Row ↔ Column')),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: _horizontal
                  ? Row(mainAxisSize: MainAxisSize.min, children: [const Text('Слева '), counter, const Text(' справа')])
                  : Column(mainAxisSize: MainAxisSize.min, children: [const Text('Сверху'), counter, const Text('снизу')]),
            ),
          ),
          ElevatedButton(onPressed: () => setState(() => _horizontal = !_horizontal), child: const Text('Переместить счётчик')),
        ],
      ),
    );
  }
}
class ClickCounter extends StatefulWidget {
  const ClickCounter({super.key});
  @override
  State<ClickCounter> createState() => _ClickCounterState();
}
class _ClickCounterState extends State<ClickCounter> {
  int _score = 0;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: () => setState(() => _score++), child: Text('Очки: $_score'));
  }
}
