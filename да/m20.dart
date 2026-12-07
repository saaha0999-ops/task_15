import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ChatScreen()));
class Message {
  final int id;
  final String text;
  Message(this.id, this.text);
}
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}
class _ChatScreenState extends State<ChatScreen> {
  final List<Message> _messages = [for (int i = 20; i >= 11; i--) Message(i, 'Сообщение номер $i')];
  int _oldest = 11;
  void _loadMore() {
    setState(() {
      for (int i = 0; i < 10 && _oldest > 1; i++) {
        _oldest--;
        _messages.add(Message(_oldest, 'Сообщение номер $_oldest'));
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Чат')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              reverse: true,
              children: [
                for (final m in _messages) Padding(key: ValueKey(m.id), padding: const EdgeInsets.all(8), child: SelectableText(m.text)),
                TextButton(onPressed: _loadMore, child: const Text('Загрузить ранее')),
              ],
            ),
          ),
          const Padding(padding: EdgeInsets.all(8), child: TextField(decoration: InputDecoration(hintText: 'Сообщение'))),
        ],
      ),
    );
  }
}
