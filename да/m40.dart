import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: DraftTabs()));
class DraftEditor extends StatefulWidget {
  const DraftEditor({super.key});
  @override
  State<DraftEditor> createState() => _DraftEditorState();
}
class _DraftEditorState extends State<DraftEditor> {
  final TextEditingController _controller = TextEditingController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(8), child: TextField(controller: _controller, maxLines: 4, decoration: const InputDecoration(hintText: 'Черновик письма', border: OutlineInputBorder())));
  }
}
class DraftTabs extends StatefulWidget {
  const DraftTabs({super.key});
  @override
  State<DraftTabs> createState() => _DraftTabsState();
}
class _DraftTabsState extends State<DraftTabs> with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 2, vsync: this)..addListener(() => setState(() {}));
  final GlobalKey _draftKey = GlobalKey();
  int _owner = 0;
  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final draft = DraftEditor(key: _draftKey);
    return Scaffold(
      appBar: AppBar(title: const Text('Черновик'), bottom: TabBar(controller: _tabs, tabs: const [Tab(text: 'Первая'), Tab(text: 'Вторая')])),
      body: IndexedStack(
        index: _tabs.index,
        children: [
          Column(children: [if (_owner == 0) draft, ElevatedButton(onPressed: () => setState(() => _owner = 1), child: const Text('Во вторую вкладку'))]),
          Column(children: [if (_owner == 1) draft, ElevatedButton(onPressed: () => setState(() => _owner = 0), child: const Text('В первую вкладку'))]),
        ],
      ),
    );
  }
}
