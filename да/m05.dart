import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: KnowledgeBase()));
class Article {
  final int id;
  final String title;
  const Article(this.id, this.title);
}
class KnowledgeBase extends StatefulWidget {
  const KnowledgeBase({super.key});
  @override
  State<KnowledgeBase> createState() => _KnowledgeBaseState();
}
class _KnowledgeBaseState extends State<KnowledgeBase> {
  final List<Article> _all = const [
    Article(1, 'Установка Flutter'),
    Article(2, 'Виджеты и состояние'),
    Article(3, 'Ключи Flutter'),
    Article(4, 'Работа с сетью'),
    Article(5, 'Тестирование'),
  ];
  String _query = '';
  @override
  Widget build(BuildContext context) {
    final shown = _all.where((a) => a.title.toLowerCase().contains(_query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('База знаний')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(decoration: const InputDecoration(hintText: 'Поиск'), onChanged: (v) => setState(() => _query = v)),
          ),
          Expanded(child: ListView(children: [for (final a in shown) AccordionItem(key: ValueKey(a.id), article: a)])),
        ],
      ),
    );
  }
}
class AccordionItem extends StatefulWidget {
  final Article article;
  const AccordionItem({super.key, required this.article});
  @override
  State<AccordionItem> createState() => _AccordionItemState();
}
class _AccordionItemState extends State<AccordionItem> {
  bool _open = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: Text(widget.article.title),
          trailing: Icon(_open ? Icons.expand_less : Icons.expand_more),
          onTap: () => setState(() => _open = !_open),
        ),
        if (_open) Padding(padding: const EdgeInsets.all(16), child: Text('Текст статьи «${widget.article.title}»')),
      ],
    );
  }
}
