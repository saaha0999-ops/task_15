import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ShoppingScreen()));
class Item {
  final String id;
  final String name;
  Item(this.id, this.name);
}
class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});
  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}
class _ShoppingScreenState extends State<ShoppingScreen> {
  final List<Item> _items = [Item('a', 'Молоко'), Item('b', 'Хлеб'), Item('c', 'Сыр'), Item('d', 'Яйца'), Item('e', 'Масло')];
  final Set<String> _done = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Покупки'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => setState(() {
              _items.removeWhere((e) => _done.contains(e.id));
              _done.clear();
            }),
          ),
        ],
      ),
      body: ListView(
        children: [
          for (final item in _items)
            BuyTile(key: ValueKey(item.id), item: item, onChanged: (v) => v ? _done.add(item.id) : _done.remove(item.id)),
        ],
      ),
    );
  }
}
class BuyTile extends StatefulWidget {
  final Item item;
  final void Function(bool) onChanged;
  const BuyTile({super.key, required this.item, required this.onChanged});
  @override
  State<BuyTile> createState() => _BuyTileState();
}
class _BuyTileState extends State<BuyTile> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: _checked,
      title: Text(widget.item.name),
      onChanged: (v) {
        setState(() => _checked = v ?? false);
        widget.onChanged(_checked);
      },
    );
  }
}
