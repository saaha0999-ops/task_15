import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: DashboardGrid()));
class DashboardGrid extends StatefulWidget {
  const DashboardGrid({super.key});
  @override
  State<DashboardGrid> createState() => _DashboardGridState();
}
class _DashboardGridState extends State<DashboardGrid> {
  final List<int> _ids = [for (int i = 1; i <= 8; i++) i];
  void _swap(int a, int b) {
    setState(() {
      final i = _ids.indexOf(a);
      final j = _ids.indexOf(b);
      _ids[i] = b;
      _ids[j] = a;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Плитки главного экрана')),
      body: GridView.count(
        crossAxisCount: 2,
        children: [
          for (final id in _ids)
            DragTarget<int>(
              key: ValueKey(id),
              onAcceptWithDetails: (d) => _swap(d.data, id),
              builder: (context, c, r) => LongPressDraggable<int>(
                data: id,
                feedback: Material(child: SizedBox(width: 120, height: 120, child: WidgetTile(id: id))),
                child: WidgetTile(id: id),
              ),
            ),
        ],
      ),
    );
  }
}
class WidgetTile extends StatefulWidget {
  final int id;
  const WidgetTile({super.key, required this.id});
  @override
  State<WidgetTile> createState() => _WidgetTileState();
}
class _WidgetTileState extends State<WidgetTile> {
  int _taps = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _taps++),
      child: Card(color: Colors.primaries[widget.id * 2], child: Center(child: Text('Плитка ${widget.id}\nТапов: $_taps', textAlign: TextAlign.center))),
    );
  }
}
