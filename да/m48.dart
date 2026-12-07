import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: KeyFactoryScreen()));
class EntityKey<T> extends ValueKey<String> {
  const EntityKey(super.value);
  @override
  bool operator ==(Object other) => other is EntityKey<T> && other.value == value;
  @override
  int get hashCode => Object.hash(T, value);
}
class KeyFactory {
  static EntityKey<T> entity<T>(Object id) => EntityKey<T>('$T:$id');
  static EntityKey<T> composite<T>(List<Object> ids) => EntityKey<T>('$T:${ids.join(':')}');
  static ValueKey<String> screen(String name) => ValueKey<String>('screen:$name');
  static ValueKey<String> button(String name) => ValueKey<String>('btn:$name');
}
class User {}
class Order {}
class KeyFactoryScreen extends StatelessWidget {
  const KeyFactoryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final keys = [KeyFactory.entity<User>(42), KeyFactory.entity<Order>(42), KeyFactory.composite<Order>([42, 'item', 7]), KeyFactory.screen('home'), KeyFactory.button('checkout')];
    return Scaffold(
      appBar: AppBar(title: const Text('KeyFactory')),
      body: ListView(
        children: [
          for (final k in keys) ListTile(key: k, title: Text(k.toString())),
          ListTile(title: Text('User:42 == Order:42 → ${KeyFactory.entity<User>(42) == KeyFactory.entity<Order>(42)}')),
          ListTile(title: Text('User:42 == User:42 → ${KeyFactory.entity<User>(42) == KeyFactory.entity<User>(42)}')),
        ],
      ),
    );
  }
}
