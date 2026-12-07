import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SortableTimers()));
class Watch {
  final int id;
  int seconds;
  Watch(this.id, this.seconds);
}
class SortableTimers extends StatefulWidget {
  const SortableTimers({super.key});
  @override
  State<SortableTimers> createState() => _SortableTimersState();
}
class _SortableTimersState extends State<SortableTimers> {
  final List<Watch> _watches = [Watch(1, 30), Watch(2, 10), Watch(3, 20)];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Секундомеры')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _watches.sort((a, b) => a.seconds.compareTo(b.seconds))),
        child: const Icon(Icons.sort),
      ),
      body: Column(children: [for (final w in _watches) WatchCard(key: ValueKey(w.id), watch: w)]),
    );
  }
}
class WatchCard extends StatefulWidget {
  final Watch watch;
  const WatchCard({super.key, required this.watch});
  @override
  State<WatchCard> createState() => _WatchCardState();
}
class _WatchCardState extends State<WatchCard> {
  Timer? _timer;
  void _toggle() {
    if (_timer != null) {
      _timer!.cancel();
      setState(() => _timer = null);
    } else {
      setState(() => _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() => widget.watch.seconds++)));
    }
  }
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text('Таймер ${widget.watch.id}: ${widget.watch.seconds} с'),
        trailing: IconButton(icon: Icon(_timer == null ? Icons.play_arrow : Icons.pause), onPressed: _toggle),
      ),
    );
  }
}
