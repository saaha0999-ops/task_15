import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: LogoutScreen()));
class LogoutScreen extends StatefulWidget {
  const LogoutScreen({super.key});
  @override
  State<LogoutScreen> createState() => _LogoutScreenState();
}
class _LogoutScreenState extends State<LogoutScreen> {
  PageStorageBucket _bucket = PageStorageBucket();
  Key _sessionKey = UniqueKey();
  int _tab = 0;
  void _logout() {
    setState(() {
      _bucket = PageStorageBucket();
      _sessionKey = UniqueKey();
      _tab = 0;
    });
  }
  @override
  Widget build(BuildContext context) {
    return PageStorage(
      bucket: _bucket,
      child: Scaffold(
        appBar: AppBar(title: const Text('Профиль'), actions: [IconButton(icon: const Icon(Icons.logout), onPressed: _logout)]),
        body: KeyedSubtree(
          key: _sessionKey,
          child: _tab == 0
              ? ListView.builder(key: const PageStorageKey<String>('tab_a'), itemCount: 100, itemBuilder: (context, i) => ListTile(title: Text('Лента A: $i')))
              : ListView.builder(key: const PageStorageKey<String>('tab_b'), itemCount: 100, itemBuilder: (context, i) => ListTile(title: Text('Лента B: $i'))),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _tab,
          onTap: (i) => setState(() => _tab = i),
          items: const [BottomNavigationBarItem(icon: Icon(Icons.list), label: 'A'), BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'B')],
        ),
      ),
    );
  }
}
