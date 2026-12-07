import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SurveyScreen()));
class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});
  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}
class _SurveyScreenState extends State<SurveyScreen> {
  final _formKey = GlobalKey<FormState>();
  int _step = 0;
  String? _required(String? v) => (v == null || v.trim().isEmpty) ? 'Обязательное поле' : null;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Анкета')),
      body: Form(
        key: _formKey,
        child: Stepper(
          currentStep: _step,
          onStepTapped: (i) => setState(() => _step = i),
          onStepContinue: () {
            if (_step < 2) {
              setState(() => _step++);
            } else if (_formKey.currentState!.validate()) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Анкета отправлена')));
            }
          },
          onStepCancel: () => setState(() => _step = _step > 0 ? _step - 1 : 0),
          steps: [
            Step(title: const Text('Имя'), isActive: _step >= 0, content: TextFormField(validator: _required, decoration: const InputDecoration(labelText: 'Имя'))),
            Step(title: const Text('Город'), isActive: _step >= 1, content: TextFormField(validator: _required, decoration: const InputDecoration(labelText: 'Город'))),
            Step(title: const Text('О себе'), isActive: _step >= 2, content: TextFormField(validator: _required, decoration: const InputDecoration(labelText: 'О себе'))),
          ],
        ),
      ),
    );
  }
}
