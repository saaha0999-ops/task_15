import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CartScreen()));
class Address {
  final int id;
  final String text;
  Address(this.id, this.text);
}
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}
class _CartScreenState extends State<CartScreen> {
  final List<Address> _addresses = [Address(1, 'Москва, Ленина 1'), Address(2, 'Казань, Баумана 5'), Address(3, 'Пермь, Мира 10')];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Доставка')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _addresses.add(_addresses.removeAt(0))),
        child: const Icon(Icons.swap_vert),
      ),
      body: ListView(children: [for (final a in _addresses) DeliveryCard(key: ValueKey(a.id), address: a)]),
    );
  }
}
class DeliveryCard extends StatefulWidget {
  final Address address;
  const DeliveryCard({super.key, required this.address});
  @override
  State<DeliveryCard> createState() => _DeliveryCardState();
}
class _DeliveryCardState extends State<DeliveryCard> {
  String _method = 'Курьер';
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(title: Text(widget.address.text)),
          for (final m in ['Курьер', 'Самовывоз', 'Почта'])
            RadioListTile<String>(title: Text(m), value: m, groupValue: _method, onChanged: (v) => setState(() => _method = v!)),
        ],
      ),
    );
  }
}
