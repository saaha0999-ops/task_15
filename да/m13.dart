import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: MailScreen()));
class Mail {
  final int id;
  final String subject;
  Mail(this.id, this.subject);
}
class MailScreen extends StatefulWidget {
  const MailScreen({super.key});
  @override
  State<MailScreen> createState() => _MailScreenState();
}
class _MailScreenState extends State<MailScreen> {
  final List<Mail> _mails = [for (int i = 1; i <= 8; i++) Mail(i, 'Письмо №$i')];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Входящие (${_mails.length})')),
      body: ListView(
        children: [
          for (final m in _mails)
            Dismissible(
              key: ValueKey(m.id),
              background: Container(color: Colors.red),
              onDismissed: (_) {
                setState(() => _mails.removeWhere((e) => e.id == m.id));
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Удалено: ${m.subject}')));
              },
              child: ListTile(leading: const Icon(Icons.mail), title: Text(m.subject)),
            ),
        ],
      ),
    );
  }
}
