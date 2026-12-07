import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: MenuCardsScreen()));
class MenuCardsScreen extends StatefulWidget {
  const MenuCardsScreen({super.key});
  @override
  State<MenuCardsScreen> createState() => _MenuCardsScreenState();
}
class _MenuCardsScreenState extends State<MenuCardsScreen> {
  final List<GlobalKey> _keys = [for (int i = 0; i < 5; i++) GlobalKey()];
  Future<void> _openMenu(int i) async {
    final box = _keys[i].currentContext!.findRenderObject() as RenderBox;
    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final topLeft = box.localToGlobal(Offset(0, box.size.height), ancestor: overlay);
    final rect = RelativeRect.fromLTRB(topLeft.dx, topLeft.dy, overlay.size.width - topLeft.dx - box.size.width, 0);
    final result = await showMenu<String>(
      context: context,
      position: rect,
      items: const [PopupMenuItem(value: 'edit', child: Text('Изменить')), PopupMenuItem(value: 'delete', child: Text('Удалить'))],
    );
    if (result != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Карточка ${i + 1}: $result')));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Меню под карточкой')),
      body: ListView(
        children: [for (int i = 0; i < _keys.length; i++) Card(key: _keys[i], child: ListTile(title: Text('Карточка ${i + 1}'), onTap: () => _openMenu(i)))],
      ),
    );
  }
}
