import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ColorBlocks()));
class ColorBlocks extends StatefulWidget {
  const ColorBlocks({super.key});
  @override
  State<ColorBlocks> createState() => _ColorBlocksState();
}
class _ColorBlocksState extends State<ColorBlocks> {
  final List<int> _ids = [0, 1, 2, 3];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Цветные блоки')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() {
          final first = _ids.first;
          _ids[0] = _ids.last;
          _ids[_ids.length - 1] = first;
        }),
        child: const Icon(Icons.swap_vert),
      ),
      body: Column(children: [for (final id in _ids) AnimBlock(key: ValueKey(id), id: id)]),
    );
  }
}
class AnimBlock extends StatefulWidget {
  final int id;
  const AnimBlock({super.key, required this.id});
  @override
  State<AnimBlock> createState() => _AnimBlockState();
}
class _AnimBlockState extends State<AnimBlock> {
  bool _big = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _big = !_big),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        height: _big ? 140 : 70,
        margin: const EdgeInsets.all(6),
        alignment: Alignment.center,
        color: Colors.primaries[widget.id * 4],
        child: Text('Блок ${widget.id}'),
      ),
    );
  }
}
