import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
void main() => runApp(const MaterialApp(home: BusinessCardScreen()));
class BusinessCardScreen extends StatefulWidget {
  const BusinessCardScreen({super.key});
  @override
  State<BusinessCardScreen> createState() => _BusinessCardScreenState();
}
class _BusinessCardScreenState extends State<BusinessCardScreen> {
  final GlobalKey _cardKey = GlobalKey();
  String _status = '';
  Future<void> _export() async {
    final boundary = _cardKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('${Directory.systemTemp.path}${Platform.pathSeparator}business_card.png');
    await file.writeAsBytes(data!.buffer.asUint8List());
    setState(() => _status = 'Сохранено: ${file.path}');
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Экспорт визитки')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RepaintBoundary(
              key: _cardKey,
              child: Container(
                width: 300,
                padding: const EdgeInsets.all(16),
                color: Colors.indigo,
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Иван Петров', style: TextStyle(color: Colors.white, fontSize: 24)),
                    Text('Flutter-разработчик', style: TextStyle(color: Colors.white70)),
                    Text('ivan@example.com', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),
            ElevatedButton(onPressed: _export, child: const Text('Сохранить в PNG')),
            Padding(padding: const EdgeInsets.all(8), child: Text(_status)),
          ],
        ),
      ),
    );
  }
}
