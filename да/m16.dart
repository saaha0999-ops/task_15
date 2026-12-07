import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SortCatalog()));
class Product {
  final int id;
  final String name;
  final double price;
  final double rating;
  final int year;
  const Product(this.id, this.name, this.price, this.rating, this.year);
}
class SortCatalog extends StatefulWidget {
  const SortCatalog({super.key});
  @override
  State<SortCatalog> createState() => _SortCatalogState();
}
class _SortCatalogState extends State<SortCatalog> {
  final List<Product> _items = const [
    Product(1, 'Телефон', 500, 4.5, 2023),
    Product(2, 'Планшет', 700, 4.1, 2021),
    Product(3, 'Часы', 200, 4.8, 2024),
    Product(4, 'Колонка', 100, 3.9, 2022),
  ];
  String _mode = 'price';
  List<Product> get _sorted {
    final list = [..._items];
    if (_mode == 'price') list.sort((a, b) => a.price.compareTo(b.price));
    if (_mode == 'rating') list.sort((a, b) => b.rating.compareTo(a.rating));
    if (_mode == 'year') list.sort((a, b) => b.year.compareTo(a.year));
    return list;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Сортировка')),
      body: Column(
        children: [
          Wrap(
            spacing: 8,
            children: [
              for (final m in {'price': 'Цена', 'rating': 'Рейтинг', 'year': 'Новизна'}.entries)
                ChoiceChip(label: Text(m.value), selected: _mode == m.key, onSelected: (_) => setState(() => _mode = m.key)),
            ],
          ),
          Expanded(child: ListView(children: [for (final p in _sorted) FavTile(key: ValueKey(p.id), product: p)])),
        ],
      ),
    );
  }
}
class FavTile extends StatefulWidget {
  final Product product;
  const FavTile({super.key, required this.product});
  @override
  State<FavTile> createState() => _FavTileState();
}
class _FavTileState extends State<FavTile> {
  bool _fav = false;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.product.name),
      subtitle: Text('${widget.product.price} ₽, ${widget.product.rating}, ${widget.product.year}'),
      trailing: IconButton(icon: Icon(_fav ? Icons.favorite : Icons.favorite_border), onPressed: () => setState(() => _fav = !_fav)),
    );
  }
}
