import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: LoanScreen()));
class LoanScreen extends StatefulWidget {
  const LoanScreen({super.key});
  @override
  State<LoanScreen> createState() => _LoanScreenState();
}
class _LoanScreenState extends State<LoanScreen> {
  static const Duration _timeout = Duration(minutes: 2);
  Key _calcKey = UniqueKey();
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _restart();
  }
  void _restart() {
    _timer?.cancel();
    _timer = Timer(_timeout, () => setState(() => _calcKey = UniqueKey()));
  }
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _restart(),
      child: Scaffold(appBar: AppBar(title: const Text('Кредитный калькулятор')), body: LoanCalculator(key: _calcKey)),
    );
  }
}
class LoanCalculator extends StatefulWidget {
  const LoanCalculator({super.key});
  @override
  State<LoanCalculator> createState() => _LoanCalculatorState();
}
class _LoanCalculatorState extends State<LoanCalculator> {
  double _sum = 100000;
  double _months = 12;
  @override
  Widget build(BuildContext context) {
    final payment = _sum / _months;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('Сумма: ${_sum.round()}'),
          Slider(value: _sum, min: 10000, max: 1000000, onChanged: (v) => setState(() => _sum = v)),
          Text('Срок: ${_months.round()} мес.'),
          Slider(value: _months, min: 3, max: 60, onChanged: (v) => setState(() => _months = v)),
          Text('Платёж: ${payment.toStringAsFixed(0)} в месяц'),
        ],
      ),
    );
  }
}
