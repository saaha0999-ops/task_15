import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: StopwatchScreen()));
class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});
  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}
class _StopwatchScreenState extends State<StopwatchScreen> {
  Key _key = UniqueKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Сброс секундомера')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SecondsTimer(key: _key),
            ElevatedButton(onPressed: () => setState(() => _key = UniqueKey()), child: const Text('Сбросить')),
          ],
        ),
      ),
    );
  }
}
class SecondsTimer extends StatefulWidget {
  const SecondsTimer({super.key});
  @override
  State<SecondsTimer> createState() => _SecondsTimerState();
}
class _SecondsTimerState extends State<SecondsTimer> {
  int _seconds = 0;
  late final Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() => _seconds++));
  }
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => Text('$_seconds с', style: const TextStyle(fontSize: 48));
}
