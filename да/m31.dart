import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PipScreen()));
class Player extends StatefulWidget {
  final bool mini;
  const Player({super.key, required this.mini});
  @override
  State<Player> createState() => _PlayerState();
}
class _PlayerState extends State<Player> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.mini ? 140 : double.infinity,
      height: widget.mini ? 80 : 220,
      color: Colors.black,
      child: AnimatedBuilder(animation: _c, builder: (context, child) => Center(child: Text('Звук идёт ${(_c.value * 4).toStringAsFixed(1)}', style: const TextStyle(color: Colors.white)))),
    );
  }
}
class PipScreen extends StatefulWidget {
  const PipScreen({super.key});
  @override
  State<PipScreen> createState() => _PipScreenState();
}
class _PipScreenState extends State<PipScreen> {
  final GlobalKey _playerKey = GlobalKey();
  final ScrollController _scroll = ScrollController();
  bool _mini = false;
  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final mini = _scroll.offset > 220;
      if (mini != _mini) setState(() => _mini = mini);
    });
  }
  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final player = Player(key: _playerKey, mini: _mini);
    return Scaffold(
      appBar: AppBar(title: const Text('Картинка в картинке')),
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scroll,
            child: Column(
              children: [
                _mini ? const SizedBox(height: 220) : player,
                for (int i = 0; i < 40; i++) ListTile(title: Text('Строка $i')),
              ],
            ),
          ),
          if (_mini) Positioned(right: 12, bottom: 12, child: player),
        ],
      ),
    );
  }
}
