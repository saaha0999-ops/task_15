import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ScrollToErrorScreen()));
class ScrollToErrorScreen extends StatefulWidget {
  const ScrollToErrorScreen({super.key});
  @override
  State<ScrollToErrorScreen> createState() => _ScrollToErrorScreenState();
}
class _ScrollToErrorScreenState extends State<ScrollToErrorScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<GlobalKey<FormFieldState<String>>> _keys = [for (int i = 0; i < 10; i++) GlobalKey<FormFieldState<String>>()];
  void _submit() {
    if (_formKey.currentState!.validate()) return;
    for (final k in _keys) {
      if (k.currentState!.hasError) {
        Scrollable.ensureVisible(k.currentContext!, duration: const Duration(milliseconds: 400), alignment: 0.3);
        break;
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Прокрутка к ошибке')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              for (int i = 0; i < _keys.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: TextFormField(
                    key: _keys[i],
                    decoration: InputDecoration(labelText: 'Поле ${i + 1}'),
                    validator: (v) => (i == 7 && (v == null || v.isEmpty)) ? 'Заполните поле 8' : null,
                  ),
                ),
              ElevatedButton(onPressed: _submit, child: const Text('Отправить')),
            ],
          ),
        ),
      ),
    );
  }
}
