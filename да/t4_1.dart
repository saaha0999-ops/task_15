import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: TwoTabsScreen()));
class TwoTabsScreen extends StatelessWidget {
  const TwoTabsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(title: const Text('PageStorageKey'), bottom: const TabBar(tabs: [Tab(text: 'Первая'), Tab(text: 'Вторая')])),
        body: TabBarView(
          children: [
            ListView.builder(
              key: const PageStorageKey<String>('first_tab'),
              itemCount: 100,
              itemBuilder: (context, i) => ListTile(title: Text('Первая вкладка: $i')),
            ),
            ListView.builder(
              key: const PageStorageKey<String>('second_tab'),
              itemCount: 100,
              itemBuilder: (context, i) => ListTile(title: Text('Вторая вкладка: $i')),
            ),
          ],
        ),
      ),
    );
  }
}
