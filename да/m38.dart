import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FireworksScreen()));
class Fireworks extends StatefulWidget {
  const Fireworks({super.key});
  @override
  State<Fireworks> createState() => _FireworksState();
}
class _FireworksState extends State<Fireworks> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 2))..forward();
  final Random _r = Random();
  late final List<double> _angles = [for (int i = 0; i < 40; i++) _r.nextDouble() * 2 * pi];
  late final List<double> _speeds = [for (int i = 0; i < 40; i++) 60 + _r.nextDouble() * 120];
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) => CustomPaint(size: Size.infinite, painter: _SparksPainter(_c.value, _angles, _speeds)),
    );
  }
}
class _SparksPainter extends CustomPainter {
  final double t;
  final List<double> angles;
  final List<double> speeds;
  _SparksPainter(this.t, this.angles, this.speeds);
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    for (int i = 0; i < angles.length; i++) {
      final p = c + Offset(cos(angles[i]), sin(angles[i])) * speeds[i] * t * 2;
      canvas.drawCircle(p, 4 * (1 - t), Paint()..color = Colors.primaries[i % Colors.primaries.length].withOpacity(1 - t));
    }
  }
  @override
  bool shouldRepaint(covariant _SparksPainter old) => old.t != t;
}
class FireworksScreen extends StatefulWidget {
  const FireworksScreen({super.key});
  @override
  State<FireworksScreen> createState() => _FireworksScreenState();
}
class _FireworksScreenState extends State<FireworksScreen> {
  Key _key = UniqueKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Салют по тапу')),
      body: GestureDetector(behavior: HitTestBehavior.opaque, onTap: () => setState(() => _key = UniqueKey()), child: Fireworks(key: _key)),
    );
  }
}
