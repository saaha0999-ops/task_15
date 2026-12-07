import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: KeyBenchmark()));
class Cell extends StatefulWidget {
  final int index;
  const Cell({super.key, required this.index});
  @override
  State<Cell> createState() => _CellState();
}
class _CellState extends State<Cell> {
  @override
  Widget build(BuildContext context) => ListTile(dense: true, title: Text('Элемент ${widget.index}'));
}
class KeyBenchmark extends StatefulWidget {
  const KeyBenchmark({super.key});
  @override
  State<KeyBenchmark> createState() => _KeyBenchmarkState();
}
class _KeyBenchmarkState extends State<KeyBenchmark> {
  static const int _count = 1000;
  final List<GlobalKey> _globalKeys = [for (int i = 0; i < _count; i++) GlobalKey()];
  bool _useGlobal = false;
  String _result = 'Нажмите «Замер»';
  int _tick = 0;
  void _measure() {
    final sw = Stopwatch()..start();
    setState(() => _tick++);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sw.stop();
      setState(() => _result = '${_useGlobal ? 'GlobalKey' : 'ValueKey'}: ${sw.elapsedMicroseconds / 1000} мс (замер №$_tick)');
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GlobalKey против ValueKey')),
      body: Column(
        children: [
          SwitchListTile(title: const Text('Использовать GlobalKey'), value: _useGlobal, onChanged: (v) => setState(() => _useGlobal = v)),
          ElevatedButton(onPressed: _measure, child: const Text('Замер')),
          Text(_result),
          Expanded(
            child: ListView(children: [for (int i = 0; i < _count; i++) Cell(key: _useGlobal ? _globalKeys[i] : ValueKey(i), index: i)]),
          ),
        ],
      ),
    );
  }
}
