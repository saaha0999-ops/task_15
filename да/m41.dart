import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FourTabsScreen()));
class FourTabsScreen extends StatefulWidget {
  const FourTabsScreen({super.key});
  @override
  State<FourTabsScreen> createState() => _FourTabsScreenState();
}
class _FourTabsScreenState extends State<FourTabsScreen> {
  static const List<String> _titles = ['Главная', 'Поиск', 'Уведомления', 'Профиль'];
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      for (final t in _titles)
        ListView.builder(key: PageStorageKey<String>('feed_$t'), itemCount: 100, itemBuilder: (context, i) => ListTile(title: Text('$t: запись $i'))),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          for (final t in _titles) BottomNavigationBarItem(icon: const Icon(Icons.circle), label: t),
        ],
      ),
    );
  }
}
