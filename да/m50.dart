import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: DashboardBuilder()));
enum Period { day, week, month }
class CardModel {
  final int id;
  final String title;
  final GlobalKey key = GlobalKey();
  CardModel(this.id, this.title);
}
class DashboardBuilder extends StatefulWidget {
  const DashboardBuilder({super.key});
  @override
  State<DashboardBuilder> createState() => _DashboardBuilderState();
}
class _DashboardBuilderState extends State<DashboardBuilder> {
  final List<List<CardModel>> _dashboards = [
    [CardModel(1, 'Продажи'), CardModel(2, 'Трафик'), CardModel(3, 'Конверсия'), CardModel(4, 'Возвраты'), CardModel(5, 'Доход')],
    [CardModel(6, 'Нагрузка'), CardModel(7, 'Ошибки'), CardModel(8, 'Задержка'), CardModel(9, 'Очередь'), CardModel(10, 'Память')],
  ];
  int _tab = 0;
  int _nextId = 100;
  int? _expandedId;
  CardModel? get _expanded {
    for (final c in _dashboards[_tab]) {
      if (c.id == _expandedId) return c;
    }
    return null;
  }
  void _add() => setState(() => _dashboards[_tab].add(CardModel(_nextId, 'Новая карточка ${_nextId++}')));
  void _delete(CardModel c) => setState(() {
        _dashboards[_tab].remove(c);
        if (_expandedId == c.id) _expandedId = null;
      });
  @override
  Widget build(BuildContext context) {
    final cards = _dashboards[_tab];
    final expanded = _expanded;
    return Scaffold(
      appBar: AppBar(title: Text('Дашборд ${_tab + 1}'), actions: [IconButton(icon: const Icon(Icons.add), onPressed: _add)]),
      body: Stack(
        children: [
          ReorderableListView(
            key: PageStorageKey<String>('dashboard_$_tab'),
            onReorder: (o, n) => setState(() {
              if (n > o) n -= 1;
              cards.insert(n, cards.removeAt(o));
            }),
            children: [
              for (final c in cards)
                Padding(
                  key: ValueKey(c.id),
                  padding: const EdgeInsets.all(8),
                  child: _expandedId == c.id
                      ? const SizedBox(height: 220, child: Center(child: Text('Карточка развёрнута')))
                      : AnalyticsCard(key: c.key, model: c, big: false, onExpand: () => setState(() => _expandedId = c.id), onDelete: () => _delete(c)),
                ),
            ],
          ),
          if (expanded != null)
            Positioned.fill(
              child: Material(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(8),
                  child: AnalyticsCard(key: expanded.key, model: expanded, big: true, onExpand: () => setState(() => _expandedId = null), onDelete: () => _delete(expanded)),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() {
          _tab = i;
          _expandedId = null;
        }),
        items: const [BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Дашборд 1'), BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Дашборд 2')],
      ),
    );
  }
}
class AnalyticsCard extends StatefulWidget {
  final CardModel model;
  final bool big;
  final VoidCallback onExpand;
  final VoidCallback onDelete;
  const AnalyticsCard({super.key, required this.model, required this.big, required this.onExpand, required this.onDelete});
  @override
  State<AnalyticsCard> createState() => _AnalyticsCardState();
}
class _AnalyticsCardState extends State<AnalyticsCard> {
  Period _period = Period.day;
  List<double> _data() {
    final r = Random(widget.model.id * 10 + _period.index);
    final n = [8, 14, 20][_period.index];
    return [for (int i = 0; i < n; i++) r.nextDouble()];
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: Text(widget.model.title, style: const TextStyle(fontSize: 18))),
                IconButton(icon: Icon(widget.big ? Icons.close_fullscreen : Icons.open_in_full), onPressed: widget.onExpand),
                IconButton(icon: const Icon(Icons.delete), onPressed: widget.onDelete),
              ],
            ),
            SegmentedButton<Period>(
              segments: const [ButtonSegment(value: Period.day, label: Text('День')), ButtonSegment(value: Period.week, label: Text('Неделя')), ButtonSegment(value: Period.month, label: Text('Месяц'))],
              selected: {_period},
              onSelectionChanged: (s) => setState(() => _period = s.first),
            ),
            SizedBox(height: widget.big ? 320 : 120, width: double.infinity, child: CustomPaint(painter: _ChartPainter(_data()))),
          ],
        ),
      ),
    );
  }
}
class _ChartPainter extends CustomPainter {
  final List<double> values;
  _ChartPainter(this.values);
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width / values.length;
    final paint = Paint()..color = Colors.indigo;
    for (int i = 0; i < values.length; i++) {
      final h = size.height * values[i];
      canvas.drawRect(Rect.fromLTWH(i * w + 2, size.height - h, w - 4, h), paint);
    }
  }
  @override
  bool shouldRepaint(covariant _ChartPainter old) => old.values != values;
}
