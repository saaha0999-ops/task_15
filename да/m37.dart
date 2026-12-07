import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FifteenPuzzle()));
class FifteenPuzzle extends StatefulWidget {
  const FifteenPuzzle({super.key});
  @override
  State<FifteenPuzzle> createState() => _FifteenPuzzleState();
}
class _FifteenPuzzleState extends State<FifteenPuzzle> {
  late List<int> _cells;
  @override
  void initState() {
    super.initState();
    _shuffle();
  }
  void _shuffle() {
    _cells = [for (int i = 1; i < 16; i++) i, 0];
    final r = Random();
    for (int k = 0; k < 200; k++) {
      final z = _cells.indexOf(0);
      final options = _neighbors(z);
      final t = options[r.nextInt(options.length)];
      _cells[z] = _cells[t];
      _cells[t] = 0;
    }
  }
  List<int> _neighbors(int i) {
    final row = i ~/ 4;
    final col = i % 4;
    return [if (row > 0) i - 4, if (row < 3) i + 4, if (col > 0) i - 1, if (col < 3) i + 1];
  }
  bool get _won {
    for (int i = 0; i < 15; i++) {
      if (_cells[i] != i + 1) return false;
    }
    return true;
  }
  void _tap(int value) {
    final i = _cells.indexOf(value);
    final z = _cells.indexOf(0);
    if (_neighbors(i).contains(z)) {
      setState(() {
        _cells[z] = value;
        _cells[i] = 0;
      });
      if (_won) {
        showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Победа!'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))]));
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    const double size = 80;
    return Scaffold(
      appBar: AppBar(title: Text(_won ? 'Победа!' : 'Пятнашки'), actions: [IconButton(icon: const Icon(Icons.shuffle), onPressed: () => setState(_shuffle))]),
      body: Center(
        child: SizedBox(
          width: size * 4,
          height: size * 4,
          child: Stack(
            children: [
              for (int v = 1; v < 16; v++)
                AnimatedPositioned(
                  key: ValueKey(v),
                  duration: const Duration(milliseconds: 200),
                  left: (_cells.indexOf(v) % 4) * size,
                  top: (_cells.indexOf(v) ~/ 4) * size,
                  width: size,
                  height: size,
                  child: GestureDetector(
                    onTap: () => _tap(v),
                    child: Container(margin: const EdgeInsets.all(2), alignment: Alignment.center, color: Colors.teal, child: Text('$v', style: const TextStyle(fontSize: 24, color: Colors.white))),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
