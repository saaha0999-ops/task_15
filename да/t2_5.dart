import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PlayerScreen()));
class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});
  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}
class _PlayerScreenState extends State<PlayerScreen> {
  Key _sessionKey = UniqueKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Сброс видеоплеера')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            PlayerSession(key: _sessionKey),
            ElevatedButton(onPressed: () => setState(() => _sessionKey = UniqueKey()), child: const Text('Перезапустить сессию')),
          ],
        ),
      ),
    );
  }
}
class PlayerSession extends StatefulWidget {
  const PlayerSession({super.key});
  @override
  State<PlayerSession> createState() => _PlayerSessionState();
}
class _PlayerSessionState extends State<PlayerSession> {
  static const int _total = 30;
  int _position = 0;
  bool _playing = true;
  late final Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_playing && _position < _total) setState(() => _position++);
    });
  }
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('$_position / $_total с', style: const TextStyle(color: Colors.white)),
          LinearProgressIndicator(value: _position / _total),
          IconButton(
            color: Colors.white,
            icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
            onPressed: () => setState(() => _playing = !_playing),
          ),
        ],
      ),
    );
  }
}
