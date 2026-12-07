import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
void main() => runApp(const MaterialApp(home: ScreenshotScreen()));
class ScreenshotScreen extends StatefulWidget {
  const ScreenshotScreen({super.key});
  @override
  State<ScreenshotScreen> createState() => _ScreenshotScreenState();
}
class _ScreenshotScreenState extends State<ScreenshotScreen> {
  final GlobalKey _boundaryKey = GlobalKey();
  Uint8List? _png;
  int _rawLength = 0;
  Future<void> _capture() async {
    final boundary = _boundaryKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2);
    final raw = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    setState(() {
      _rawLength = raw!.lengthInBytes;
      _png = png!.buffer.asUint8List();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Скриншот виджета')),
      body: Column(
        children: [
          RepaintBoundary(
            key: _boundaryKey,
            child: Container(
              width: 240,
              height: 120,
              alignment: Alignment.center,
              decoration: const BoxDecoration(gradient: LinearGradient(colors: [Colors.orange, Colors.pink])),
              child: const Text('Снимаемый виджет', style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
          ),
          ElevatedButton(onPressed: _capture, child: const Text('Сделать снимок')),
          if (_png != null) ...[Text('Байт пикселей RGBA: $_rawLength'), Image.memory(_png!, width: 240)],
        ],
      ),
    );
  }
}
