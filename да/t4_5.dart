import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ResetStorageScreen()));
class ResetStorageScreen extends StatefulWidget {
  const ResetStorageScreen({super.key});
  @override
  State<ResetStorageScreen> createState() => _ResetStorageScreenState();
}
class _ResetStorageScreenState extends State<ResetStorageScreen> {
  final ScrollController _controller = ScrollController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        key: const PageStorageKey<String>('reset_scroll'),
        controller: _controller,
        slivers: [
          SliverAppBar(
            pinned: true,
            title: const Text('Сброс позиции'),
            actions: [
              Builder(
                builder: (innerContext) => TextButton(
                  onPressed: () {
                    PageStorage.of(innerContext).writeState(innerContext, 0.0);
                    _controller.jumpTo(0);
                  },
                  child: const Text('В начало', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
          SliverList(delegate: SliverChildBuilderDelegate((context, i) => ListTile(title: Text('Строка $i')), childCount: 200)),
        ],
      ),
    );
  }
}
