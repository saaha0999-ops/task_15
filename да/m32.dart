import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: AdaptiveFilters()));
class FiltersPanel extends StatefulWidget {
  const FiltersPanel({super.key});
  @override
  State<FiltersPanel> createState() => _FiltersPanelState();
}
class _FiltersPanelState extends State<FiltersPanel> {
  final Map<String, bool> _values = {'Новинки': false, 'Скидки': false, 'В наличии': false};
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [for (final e in _values.entries) CheckboxListTile(title: Text(e.key), value: e.value, onChanged: (v) => setState(() => _values[e.key] = v ?? false))],
    );
  }
}
class AdaptiveFilters extends StatefulWidget {
  const AdaptiveFilters({super.key});
  @override
  State<AdaptiveFilters> createState() => _AdaptiveFiltersState();
}
class _AdaptiveFiltersState extends State<AdaptiveFilters> {
  final GlobalKey _filtersKey = GlobalKey();
  bool? _forceTablet;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Адаптивные фильтры'),
        actions: [IconButton(icon: const Icon(Icons.devices), onPressed: () => setState(() => _forceTablet = !(_forceTablet ?? (MediaQuery.of(context).size.width > 600))))],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final tablet = _forceTablet ?? constraints.maxWidth > 600;
          final filters = SizedBox(width: tablet ? 260 : null, child: FiltersPanel(key: _filtersKey));
          final content = const Center(child: Text('Содержимое каталога'));
          if (tablet) return Row(children: [filters, Expanded(child: content)]);
          return Column(children: [Expanded(child: content), Material(elevation: 8, child: filters)]);
        },
      ),
    );
  }
}
