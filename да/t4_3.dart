import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: KeyedSubtreeScreen()));
class ThirdPartyChart extends StatelessWidget {
  final int seed;
  const ThirdPartyChart(this.seed);
  @override
  Widget build(BuildContext context) {
    final r = Random(seed);
    return SizedBox(height: 80, child: CustomPaint(painter: _BarsPainter([for (int i = 0; i < 8; i++) r.nextDouble()])));
  }
}
class _BarsPainter extends CustomPainter {
  final List<double> values;
  _BarsPainter(this.values);
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width / values.length;
    for (int i = 0; i < values.length; i++) {
      canvas.drawRect(Rect.fromLTWH(i * w + 2, size.height * (1 - values[i]), w - 4, size.height * values[i]), Paint()..color = Colors.teal);
    }
  }
  @override
  bool shouldRepaint(covariant _BarsPainter old) => old.values != values;
}
class KeyedSubtreeScreen extends StatefulWidget {
  const KeyedSubtreeScreen({super.key});
  @override
  State<KeyedSubtreeScreen> createState() => _KeyedSubtreeScreenState();
}
class _KeyedSubtreeScreenState extends State<KeyedSubtreeScreen> {
  final List<int> _ids = [1, 2, 3, 4];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KeyedSubtree')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _ids.add(_ids.removeAt(0))),
        child: const Icon(Icons.swap_vert),
      ),
      body: ListView(
        children: [
          for (final id in _ids)
            KeyedSubtree(
              key: ValueKey(id),
              child: Card(child: ListTile(title: Text('График $id'), subtitle: ThirdPartyChart(id))),
            ),
        ],
      ),
    );
  }
}
