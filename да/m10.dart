import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SettingsScreen()));
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}
class _SettingsScreenState extends State<SettingsScreen> {
  final Map<String, List<String>> _titles = {
    'news': ['Новости', 'News'],
    'chat': ['Сообщения', 'Messages'],
    'promo': ['Акции', 'Promotions'],
  };
  int _lang = 0;
  @override
  Widget build(BuildContext context) {
    final ids = _lang == 0 ? _titles.keys.toList() : _titles.keys.toList().reversed.toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(_lang == 0 ? 'Уведомления' : 'Notifications'),
        actions: [TextButton(onPressed: () => setState(() => _lang = 1 - _lang), child: Text(_lang == 0 ? 'EN' : 'RU', style: const TextStyle(color: Colors.white)))],
      ),
      body: ListView(children: [for (final id in ids) PushSwitch(key: ValueKey(id), title: _titles[id]![_lang])]),
    );
  }
}
class PushSwitch extends StatefulWidget {
  final String title;
  const PushSwitch({super.key, required this.title});
  @override
  State<PushSwitch> createState() => _PushSwitchState();
}
class _PushSwitchState extends State<PushSwitch> {
  bool _on = false;
  @override
  Widget build(BuildContext context) {
    return SwitchListTile(title: Text(widget.title), value: _on, onChanged: (v) => setState(() => _on = v));
  }
}
