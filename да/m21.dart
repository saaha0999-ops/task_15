import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SpotlightScreen()));
class SpotlightScreen extends StatefulWidget {
  const SpotlightScreen({super.key});
  @override
  State<SpotlightScreen> createState() => _SpotlightScreenState();
}
class _SpotlightScreenState extends State<SpotlightScreen> {
  final GlobalKey _buttonKey = GlobalKey();
  Rect? _hole;
  void _showTutorial() {
    final box = _buttonKey.currentContext!.findRenderObject() as RenderBox;
    final pos = box.localToGlobal(Offset.zero);
    setState(() => _hole = (pos & box.size).inflate(8));
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(title: const Text('Spotlight')),
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(key: _buttonKey, onPressed: () {}, child: const Text('Добавить в корзину')),
                TextButton(onPressed: _showTutorial, child: const Text('Показать подсказку')),
              ],
            ),
          ),
        ),
        if (_hole != null)
          Positioned.fill(
            child: GestureDetector(onTap: () => setState(() => _hole = null), child: CustomPaint(painter: _HolePainter(_hole!))),
          ),
      ],
    );
  }
}
class _HolePainter extends CustomPainter {
  final Rect hole;
  _HolePainter(this.hole);
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path.combine(
      PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      Path()..addRRect(RRect.fromRectAndRadius(hole, const Radius.circular(12))),
    );
    canvas.drawPath(path, Paint()..color = Colors.black87);
  }
  @override
  bool shouldRepaint(covariant _HolePainter old) => old.hole != hole;
}
