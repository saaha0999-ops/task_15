import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: AnimatedRemoveScreen()));
class Item {
  final int id;
  Item(this.id);
}
class AnimatedRemoveScreen extends StatefulWidget {
  const AnimatedRemoveScreen({super.key});
  @override
  State<AnimatedRemoveScreen> createState() => _AnimatedRemoveScreenState();
}
class _AnimatedRemoveScreenState extends State<AnimatedRemoveScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<Item> _items = [Item(1), Item(2), Item(3), Item(4)];
  int _nextId = 5;
  void _remove(int id) {
    final index = _items.indexWhere((e) => e.id == id);
    final removed = _items.removeAt(index);
    _listKey.currentState!.removeItem(
      index,
      (context, animation) => SizeTransition(
        key: ValueKey(removed.id),
        sizeFactor: animation,
        child: ListTile(title: Text('Элемент ${removed.id}'), tileColor: Colors.red.shade100),
      ),
    );
  }
  void _add() {
    _items.insert(0, Item(_nextId++));
    _listKey.currentState!.insertItem(0);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedList + ValueKey')),
      floatingActionButton: FloatingActionButton(onPressed: _add, child: const Icon(Icons.add)),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: _items.length,
        itemBuilder: (context, index, animation) {
          final item = _items[index];
          return SizeTransition(
            key: ValueKey(item.id),
            sizeFactor: animation,
            child: AnimatedTile(id: item.id, onDelete: () => _remove(item.id)),
          );
        },
      ),
    );
  }
}
class AnimatedTile extends StatefulWidget {
  final int id;
  final VoidCallback onDelete;
  const AnimatedTile({super.key, required this.id, required this.onDelete});
  @override
  State<AnimatedTile> createState() => _AnimatedTileState();
}
class _AnimatedTileState extends State<AnimatedTile> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(value: _checked, onChanged: (v) => setState(() => _checked = v ?? false)),
      title: Text('Элемент ${widget.id}'),
      trailing: IconButton(icon: const Icon(Icons.delete), onPressed: widget.onDelete),
    );
  }
}
