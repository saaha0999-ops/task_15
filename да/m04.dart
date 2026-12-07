import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: RatingCatalog()));
class Product {
  final int id;
  final String name;
  final String category;
  const Product(this.id, this.name, this.category);
}
class RatingCatalog extends StatefulWidget {
  const RatingCatalog({super.key});
  @override
  State<RatingCatalog> createState() => _RatingCatalogState();
}
class _RatingCatalogState extends State<RatingCatalog> {
  final List<Product> _all = const [
    Product(1, 'Ноутбук', 'Техника'),
    Product(2, 'Телефон', 'Техника'),
    Product(3, 'Футболка', 'Одежда'),
    Product(4, 'Куртка', 'Одежда'),
    Product(5, 'Наушники', 'Техника'),
  ];
  String? _category;
  @override
  Widget build(BuildContext context) {
    final shown = _all.where((p) => _category == null || p.category == _category).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Каталог с рейтингом')),
      body: Column(
        children: [
          Wrap(
            spacing: 8,
            children: [
              for (final c in [null, 'Техника', 'Одежда'])
                ChoiceChip(label: Text(c ?? 'Все'), selected: _category == c, onSelected: (_) => setState(() => _category = c)),
            ],
          ),
          Expanded(child: ListView(children: [for (final p in shown) StarCard(key: ValueKey(p.id), product: p)])),
        ],
      ),
    );
  }
}
class StarCard extends StatefulWidget {
  final Product product;
  const StarCard({super.key, required this.product});
  @override
  State<StarCard> createState() => _StarCardState();
}
class _StarCardState extends State<StarCard> {
  int _stars = 0;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(widget.product.name),
        subtitle: Row(
          children: [
            for (int i = 1; i <= 5; i++)
              GestureDetector(onTap: () => setState(() => _stars = i), child: Icon(i <= _stars ? Icons.star : Icons.star_border, color: Colors.amber)),
          ],
        ),
      ),
    );
  }
}
