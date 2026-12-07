import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PauseScreen()));
class VideoPlayer extends StatefulWidget {
  const VideoPlayer({super.key});
  @override
  State<VideoPlayer> createState() => VideoPlayerState();
}
class VideoPlayerState extends State<VideoPlayer> {
  int _seconds = 0;
  bool _playing = true;
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_playing) setState(() => _seconds++);
    });
  }
  void pause() => setState(() => _playing = false);
  void play() => setState(() => _playing = true);
  bool get isPlaying => _playing;
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Container(color: Colors.black, padding: const EdgeInsets.all(24), child: Text('${_playing ? 'Играет' : 'Пауза'}: $_seconds с', style: const TextStyle(color: Colors.white)));
  }
}
class PauseScreen extends StatelessWidget {
  const PauseScreen({super.key});
  static final GlobalKey<VideoPlayerState> _playerKey = GlobalKey<VideoPlayerState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Управление плеером')),
      body: Column(
        children: [
          VideoPlayer(key: _playerKey),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: () => _playerKey.currentState?.pause(), child: const Text('Пауза')),
              const SizedBox(width: 8),
              ElevatedButton(onPressed: () => _playerKey.currentState?.play(), child: const Text('Играть')),
            ],
          ),
        ],
      ),
    );
  }
}
