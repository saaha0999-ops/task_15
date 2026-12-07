import 'package:flutter/material.dart';
final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
class DrawerService {
  static void open() => scaffoldKey.currentState?.openDrawer();
  static void close() => scaffoldKey.currentState?.closeDrawer();
}
void main() => runApp(const MaterialApp(home: DrawerScreen()));
class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(title: const Text('Drawer из сервиса'), automaticallyImplyLeading: false),
      drawer: const Drawer(child: Center(child: Text('Боковое меню'))),
      body: Center(child: ElevatedButton(onPressed: DrawerService.open, child: const Text('Открыть через сервис'))),
    );
  }
}
