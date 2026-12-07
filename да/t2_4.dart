import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PerformanceScreen()));
int createdStates = 0;
class PerformanceScreen extends StatefulWidget {
  const PerformanceScreen({super.key});
  @override
  State<PerformanceScreen> createState() => _PerformanceScreenState();
}
class _PerformanceScreenState extends State<PerformanceScreen> {
  bool _useUnique = false;
  String _result = 'Нажмите «Перерисовать»';
  void _rebuild() {
    createdStates = 0;
    final sw = Stopwatch()..start();
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sw.stop();
      setState(() => _result = '${_useUnique ? 'UniqueKey' : 'ValueKey'}: ${sw.elapsedMilliseconds} мс, создано State: $createdStates');
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ValueKey против UniqueKey')),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Генерировать UniqueKey в build()'),
            value: _useUnique,
            onChanged: (v) => setState(() => _useUnique = v),
          ),
          ElevatedButton(onPressed: _rebuild, child: const Text('Перерисовать')),
          Text(_result),
          Expanded(
            child: ListView(
              children: [for (int i = 0; i < 500; i++) HeavyTile(key: _useUnique ? UniqueKey() : ValueKey(i), index: i)],
            ),
          ),
        ],
      ),
    );
  }
}
class HeavyTile extends StatefulWidget {
  final int index;
  const HeavyTile({super.key, required this.index});
  @override
  State<HeavyTile> createState() => _HeavyTileState();
}
class _HeavyTileState extends State<HeavyTile> {
  @override
  void initState() {
    super.initState();
    createdStates++;
  }
  @override
  Widget build(BuildContext context) => ListTile(title: Text('Элемент ${widget.index}'));
}
