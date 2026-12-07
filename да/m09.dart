import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SamplesScreen()));
class Sample {
  final int id;
  final String name;
  Sample(this.id, this.name);
}
class SamplesScreen extends StatefulWidget {
  const SamplesScreen({super.key});
  @override
  State<SamplesScreen> createState() => _SamplesScreenState();
}
class _SamplesScreenState extends State<SamplesScreen> {
  final List<Sample> _samples = [Sample(1, 'Бит'), Sample(2, 'Бас'), Sample(3, 'Синтезатор'), Sample(4, 'Вокал')];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Аудио-семплы'),
        actions: [IconButton(icon: const Icon(Icons.delete), onPressed: () => setState(() => _samples.removeAt(0)))],
      ),
      body: ListView(children: [for (final s in _samples) SampleTile(key: ValueKey(s.id), sample: s)]),
    );
  }
}
class SampleTile extends StatefulWidget {
  final Sample sample;
  const SampleTile({super.key, required this.sample});
  @override
  State<SampleTile> createState() => _SampleTileState();
}
class _SampleTileState extends State<SampleTile> {
  double _progress = 0;
  Timer? _timer;
  void _play() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 200), (t) {
      if (_progress >= 1) {
        t.cancel();
      } else {
        setState(() => _progress += 0.05);
      }
    });
  }
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.sample.name),
      subtitle: LinearProgressIndicator(value: _progress.clamp(0, 1)),
      trailing: IconButton(icon: const Icon(Icons.play_arrow), onPressed: _play),
    );
  }
}
