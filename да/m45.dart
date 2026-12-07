import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PriceFilterScreen()));
class PriceFilterScreen extends StatefulWidget {
  const PriceFilterScreen({super.key});
  @override
  State<PriceFilterScreen> createState() => _PriceFilterScreenState();
}
class _PriceFilterScreenState extends State<PriceFilterScreen> {
  RangeValues _range = const RangeValues(1000, 50000);
  bool _onlyDiscount = false;
  Future<void> _openDialog() async {
    await showDialog<void>(
      context: context,
      builder: (_) => FilterDialog(
        range: _range,
        onlyDiscount: _onlyDiscount,
        onApply: (r, d) => setState(() {
          _range = r;
          _onlyDiscount = d;
        }),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Фильтр цен')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Цена: ${_range.start.round()} – ${_range.end.round()}, скидки: $_onlyDiscount'),
            ElevatedButton(onPressed: _openDialog, child: const Text('Открыть фильтры')),
          ],
        ),
      ),
    );
  }
}
class FilterDialog extends StatefulWidget {
  final RangeValues range;
  final bool onlyDiscount;
  final void Function(RangeValues, bool) onApply;
  const FilterDialog({super.key, required this.range, required this.onlyDiscount, required this.onApply});
  @override
  State<FilterDialog> createState() => _FilterDialogState();
}
class _FilterDialogState extends State<FilterDialog> {
  late RangeValues _range = widget.range;
  late bool _discount = widget.onlyDiscount;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Фильтры'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RangeSlider(values: _range, min: 0, max: 100000, onChanged: (v) => setState(() => _range = v)),
          SwitchListTile(title: const Text('Только скидки'), value: _discount, onChanged: (v) => setState(() => _discount = v)),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            widget.onApply(_range, _discount);
            Navigator.pop(context);
          },
          child: const Text('Применить'),
        ),
      ],
    );
  }
}
