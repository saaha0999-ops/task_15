import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ExpansionScreen()));
class ExpansionScreen extends StatefulWidget {
  const ExpansionScreen({super.key});
  @override
  State<ExpansionScreen> createState() => _ExpansionScreenState();
}
class _ExpansionScreenState extends State<ExpansionScreen> {
  int _tab = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Категории')),
      body: _tab == 0
          ? ListView(
              children: [
                for (int i = 1; i <= 5; i++)
                  ExpansionTile(
                    key: PageStorageKey<String>('category_$i'),
                    title: Text('Категория $i'),
                    children: [for (int j = 1; j <= 3; j++) ListTile(title: Text('Товар $i.$j'))],
                  ),
              ],
            )
          : const Center(child: Text('Другой экран')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        items: const [BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Каталог'), BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Инфо')],
      ),
    );
  }
}
