import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PointerTooltipScreen()));
class PointerTooltipScreen extends StatefulWidget {
  const PointerTooltipScreen({super.key});
  @override
  State<PointerTooltipScreen> createState() => _PointerTooltipScreenState();
}
class _PointerTooltipScreenState extends State<PointerTooltipScreen> {
  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _targetKey = GlobalKey();
  Rect? _target;
  void _toggle() {
    if (_target != null) {
      setState(() => _target = null);
      return;
    }
    final stackBox = _stackKey.currentContext!.findRenderObject() as RenderBox;
    final box = _targetKey.currentContext!.findRenderObject() as RenderBox;
    setState(() => _target = stackBox.globalToLocal(box.localToGlobal(Offset.zero)) & box.size);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        key: _stackKey,
        children: [
          Positioned(left: 60, top: 300, child: ElevatedButton(key: _targetKey, onPressed: _toggle, child: const Text('Цель'))),
          if (_target != null) ...[
            Positioned(left: 20, top: _target!.top - 90, width: 220, child: Container(padding: const EdgeInsets.all(12), color: Colors.black87, child: const Text('Подсказка', style: TextStyle(color: Colors.white)))),
            Positioned(left: _target!.center.dx - 12, top: _target!.top - 30, width: 24, height: 24, child: CustomPaint(painter: _TrianglePainter())),
          ],
        ],
      ),
    );
  }
}
class _TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = Colors.black87);
  }
  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
