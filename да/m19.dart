import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: BannerScreen()));
class Banner1 {
  final int id;
  final String text;
  Banner1(this.id, this.text);
}
class BannerScreen extends StatefulWidget {
  const BannerScreen({super.key});
  @override
  State<BannerScreen> createState() => _BannerScreenState();
}
class _BannerScreenState extends State<BannerScreen> {
  final PageController _controller = PageController();
  List<Banner1> _banners = [for (int i = 1; i <= 4; i++) Banner1(i, 'Баннер $i')];
  int _version = 1;
  Timer? _timer;
  int _index = 0;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      _index = (_index + 1) % _banners.length;
      _controller.animateToPage(_index, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    });
  }
  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Данные v$_version'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() {
              _version++;
              _banners = [for (int i = 1; i <= 4; i++) Banner1(i, 'Баннер $i (v$_version)')];
            }),
          ),
        ],
      ),
      body: PageView(
        controller: _controller,
        onPageChanged: (i) => _index = i,
        children: [for (final b in _banners) Container(key: ValueKey(b.id), color: Colors.primaries[b.id * 3], alignment: Alignment.center, child: Text(b.text, style: const TextStyle(fontSize: 28)))],
      ),
    );
  }
}
