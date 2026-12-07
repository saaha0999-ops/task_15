import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SwitcherScreen()));
class SwitcherScreen extends StatefulWidget {
  const SwitcherScreen({super.key});
  @override
  State<SwitcherScreen> createState() => _SwitcherScreenState();
}
class _SwitcherScreenState extends State<SwitcherScreen> {
  final List<IconData> _icons = [Icons.favorite, Icons.star, Icons.bolt, Icons.cloud];
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedSwitcher + UniqueKey')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              transitionBuilder: (child, animation) => RotationTransition(
                turns: Tween<double>(begin: 0.5, end: 1).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: Icon(_icons[_index], key: UniqueKey(), size: 96, color: Colors.deepPurple),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _index = (_index + 1) % _icons.length),
              child: const Text('Сменить иконку'),
            ),
          ],
        ),
      ),
    );
  }
}
