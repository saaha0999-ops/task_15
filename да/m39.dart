import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CompareSlider()));
class CounterPanel extends StatefulWidget {
  final String title;
  final Color color;
  const CounterPanel({super.key, required this.title, required this.color});
  @override
  State<CounterPanel> createState() => _CounterPanelState();
}
class _CounterPanelState extends State<CounterPanel> {
  int _n = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.color,
      alignment: Alignment.center,
      child: ElevatedButton(onPressed: () => setState(() => _n++), child: Text('${widget.title}: $_n')),
    );
  }
}
class CompareSlider extends StatefulWidget {
  const CompareSlider({super.key});
  @override
  State<CompareSlider> createState() => _CompareSliderState();
}
class _CompareSliderState extends State<CompareSlider> {
  final GlobalKey _leftKey = GlobalKey();
  final GlobalKey _rightKey = GlobalKey();
  double _split = 0.5;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Сравнение экранов')),
      body: LayoutBuilder(
        builder: (context, box) => GestureDetector(
          onHorizontalDragUpdate: (d) => setState(() => _split = (_split + d.delta.dx / box.maxWidth).clamp(0.1, 0.9)),
          child: Stack(
            children: [
              Positioned.fill(child: CounterPanel(key: _rightKey, title: 'Справа', color: Colors.lightBlue.shade100)),
              Positioned.fill(
                child: ClipRect(clipper: _SplitClipper(_split), child: CounterPanel(key: _leftKey, title: 'Слева', color: Colors.orange.shade100)),
              ),
              Positioned(left: box.maxWidth * _split - 2, top: 0, bottom: 0, width: 4, child: const ColoredBox(color: Colors.black)),
            ],
          ),
        ),
      ),
    );
  }
}
class _SplitClipper extends CustomClipper<Rect> {
  final double split;
  _SplitClipper(this.split);
  @override
  Rect getClip(Size size) => Rect.fromLTWH(0, 0, size.width * split, size.height);
  @override
  bool shouldReclip(covariant _SplitClipper old) => old.split != split;
}
