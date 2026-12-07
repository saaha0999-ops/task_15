import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: NestedScrollScreen()));
class NestedScrollScreen extends StatelessWidget {
  const NestedScrollScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Вложенный скролл')),
      body: ListView.builder(
        key: const PageStorageKey<String>('vertical_list'),
        itemCount: 30,
        itemBuilder: (context, i) {
          if (i != 3) return ListTile(title: Text('Строка $i'));
          return SizedBox(
            height: 120,
            child: ListView.builder(
              key: const PageStorageKey<String>('horizontal_carousel'),
              scrollDirection: Axis.horizontal,
              itemCount: 40,
              itemBuilder: (context, j) => Container(
                width: 100,
                margin: const EdgeInsets.all(8),
                color: Colors.primaries[j % Colors.primaries.length],
                alignment: Alignment.center,
                child: Text('$j'),
              ),
            ),
          );
        },
      ),
    );
  }
}
