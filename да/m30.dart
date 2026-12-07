import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: MeasureScreen()));
class ReviewCard extends StatelessWidget {
  final String text;
  const ReviewCard({super.key, required this.text});
  @override
  Widget build(BuildContext context) => Container(width: 300, padding: const EdgeInsets.all(12), color: Colors.amber.shade100, child: Text(text));
}
class MeasureScreen extends StatefulWidget {
  const MeasureScreen({super.key});
  @override
  State<MeasureScreen> createState() => _MeasureScreenState();
}
class _MeasureScreenState extends State<MeasureScreen> {
  final GlobalKey _reviewKey = GlobalKey();
  final String _text = 'Очень длинный отзыв о товаре. ' * 12;
  double? _height;
  bool _show = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final box = _reviewKey.currentContext!.findRenderObject() as RenderBox;
      setState(() => _height = box.size.height);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_height == null ? 'Измерение...' : 'Высота отзыва: ${_height!.toStringAsFixed(1)}')),
      body: Column(
        children: [
          Offstage(child: ReviewCard(key: _reviewKey, text: _text)),
          ElevatedButton(onPressed: () => setState(() => _show = true), child: const Text('Показать отзыв')),
          if (_show) ReviewCard(text: _text),
        ],
      ),
    );
  }
}
