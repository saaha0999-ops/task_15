import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: TreeScreen()));
class Node {
  final String name;
  final List<Node> children;
  Node(this.name, [this.children = const []]);
}
class TreeScreen extends StatelessWidget {
  const TreeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final roots = [
      Node('Электроника', [Node('Телефоны', [Node('Android'), Node('iOS')]), Node('Ноутбуки')]),
      Node('Одежда', [Node('Мужская'), Node('Женская', [Node('Платья')])]),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Каталог категорий')),
      body: ListView(children: [for (final n in roots) TreeNode(key: ObjectKey(n), node: n, depth: 0)]),
    );
  }
}
class TreeNode extends StatefulWidget {
  final Node node;
  final int depth;
  const TreeNode({super.key, required this.node, required this.depth});
  @override
  State<TreeNode> createState() => _TreeNodeState();
}
class _TreeNodeState extends State<TreeNode> {
  bool _open = false;
  @override
  Widget build(BuildContext context) {
    final n = widget.node;
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.only(left: 16.0 + widget.depth * 24),
          leading: Icon(n.children.isEmpty ? Icons.description : (_open ? Icons.folder_open : Icons.folder)),
          title: Text(n.name),
          onTap: n.children.isEmpty ? null : () => setState(() => _open = !_open),
        ),
        if (_open) for (final c in n.children) TreeNode(key: ObjectKey(c), node: c, depth: widget.depth + 1),
      ],
    );
  }
}
