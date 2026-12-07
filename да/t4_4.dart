import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ReadStorageScreen()));
class ReadStorageScreen extends StatefulWidget {
  const ReadStorageScreen({super.key});
  @override
  State<ReadStorageScreen> createState() => _ReadStorageScreenState();
}
class _ReadStorageScreenState extends State<ReadStorageScreen> {
  String _info = 'Прокрутите список и нажмите кнопку';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        key: const PageStorageKey<String>('catalog_scroll'),
        slivers: [
          SliverAppBar(
            pinned: true,
            title: Text(_info),
            actions: [
              Builder(
                builder: (innerContext) => IconButton(
                  icon: const Icon(Icons.download),
                  onPressed: () {
                    final saved = PageStorage.of(innerContext).readState(innerContext);
                    setState(() => _info = 'Сохранено: $saved');
                  },
                ),
              ),
            ],
          ),
          SliverList(delegate: SliverChildBuilderDelegate((context, i) => ListTile(title: Text('Товар #$i')), childCount: 200)),
        ],
      ),
    );
  }
}
