import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CoachMarkScreen()));
class CoachMarkScreen extends StatefulWidget {
  const CoachMarkScreen({super.key});
  @override
  State<CoachMarkScreen> createState() => _CoachMarkScreenState();
}
class _CoachMarkScreenState extends State<CoachMarkScreen> {
  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _buttonKey = GlobalKey();
  Rect? _target;
  void _show() {
    final stackBox = _stackKey.currentContext!.findRenderObject() as RenderBox;
    final box = _buttonKey.currentContext!.findRenderObject() as RenderBox;
    final topLeft = stackBox.globalToLocal(box.localToGlobal(Offset.zero));
    setState(() => _target = topLeft & box.size);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coach Mark')),
      body: Stack(
        key: _stackKey,
        children: [
          Center(child: ElevatedButton(key: _buttonKey, onPressed: _show, child: const Text('Целевая кнопка'))),
          if (_target != null)
            Positioned(
              left: _target!.center.dx - 90,
              top: _target!.top - 80,
              width: 180,
              child: GestureDetector(
                onTap: () => setState(() => _target = null),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(8)),
                      child: const Text('Нажмите сюда', style: TextStyle(color: Colors.white)),
                    ),
                    const Icon(Icons.arrow_drop_down, size: 36, color: Colors.black87),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
