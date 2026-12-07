import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CommentsScreen()));
class Editor extends StatefulWidget {
  const Editor({super.key});
  @override
  State<Editor> createState() => _EditorState();
}
class _EditorState extends State<Editor> {
  final TextEditingController _controller = TextEditingController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(8), child: TextField(controller: _controller, decoration: const InputDecoration(hintText: 'Ваш комментарий', border: OutlineInputBorder())));
  }
}
class CommentsScreen extends StatefulWidget {
  const CommentsScreen({super.key});
  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}
class _CommentsScreenState extends State<CommentsScreen> {
  final GlobalKey _editorKey = GlobalKey();
  bool _pinned = false;
  @override
  Widget build(BuildContext context) {
    final editor = Editor(key: _editorKey);
    return Scaffold(
      appBar: AppBar(title: const Text('Комментарии'), actions: [IconButton(icon: Icon(_pinned ? Icons.push_pin : Icons.push_pin_outlined), onPressed: () => setState(() => _pinned = !_pinned))]),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(children: [if (!_pinned) editor, for (int i = 1; i <= 15; i++) ListTile(title: Text('Комментарий $i'))]),
            ),
          ),
          if (_pinned) editor,
        ],
      ),
    );
  }
}
