import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FlyScreen()));
class FlyScreen extends StatefulWidget {
  const FlyScreen({super.key});
  @override
  State<FlyScreen> createState() => _FlyScreenState();
}
class _FlyScreenState extends State<FlyScreen> {
  final GlobalKey _cartKey = GlobalKey();
  final List<GlobalKey> _itemKeys = [for (int i = 0; i < 4; i++) GlobalKey()];
  int _count = 0;
  Offset _center(GlobalKey k) {
    final box = k.currentContext!.findRenderObject() as RenderBox;
    return box.localToGlobal(box.size.center(Offset.zero));
  }
  void _fly(int i) {
    final from = _center(_itemKeys[i]);
    final to = _center(_cartKey);
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
        onEnd: () {
          entry.remove();
          setState(() => _count++);
        },
        builder: (context, t, child) {
          final p = Offset.lerp(from, to, t)!;
          return Positioned(left: p.dx - 15, top: p.dy - 15, child: IgnorePointer(child: Opacity(opacity: 1 - t * 0.5, child: child)));
        },
        child: Container(width: 30, height: 30, decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle)),
      ),
    );
    Overlay.of(context).insert(entry);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Магазин'),
        actions: [Padding(padding: const EdgeInsets.all(16), child: Icon(Icons.shopping_cart, key: _cartKey)), Center(child: Text('$_count'))],
      ),
      body: ListView(
        children: [
          for (int i = 0; i < _itemKeys.length; i++)
            ListTile(
              leading: Icon(Icons.shopping_bag, key: _itemKeys[i]),
              title: Text('Товар ${i + 1}'),
              trailing: IconButton(icon: const Icon(Icons.add_shopping_cart), onPressed: () => _fly(i)),
            ),
        ],
      ),
    );
  }
}
