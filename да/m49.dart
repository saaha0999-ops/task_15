import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CheckoutScreen()));
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}
class _CheckoutScreenState extends State<CheckoutScreen> {
  String _status = 'Корзина';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Оформление')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_status, key: const ValueKey('status_text')),
            ElevatedButton(key: const ValueKey('btn_checkout'), onPressed: () => setState(() => _status = 'Заказ оформлен'), child: const Text('Оформить заказ')),
          ],
        ),
      ),
    );
  }
}
