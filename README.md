# Практическая работа №15. Keys во Flutter

## Тема 1, задание 1. Воспроизведение бага без ключей

`lib/t1_1.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: NoKeyScreen()));
class NoKeyScreen extends StatefulWidget {
  const NoKeyScreen({super.key});
  @override
  State<NoKeyScreen> createState() => _NoKeyScreenState();
}
class _NoKeyScreenState extends State<NoKeyScreen> {
  final List<String> _titles = ['Купить молоко', 'Сдать лабораторную работу', 'Запустить сборку проекта'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Баг без ключей')),
      body: Column(
        children: [
          for (int i = 0; i < _titles.length; i++)
            CheckTile(title: _titles[i], onDelete: () => setState(() => _titles.removeAt(i))),
        ],
      ),
    );
  }
}
class CheckTile extends StatefulWidget {
  final String title;
  final VoidCallback onDelete;
  const CheckTile({super.key, required this.title, required this.onDelete});
  @override
  State<CheckTile> createState() => _CheckTileState();
}
class _CheckTileState extends State<CheckTile> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(value: _checked, onChanged: (v) => setState(() => _checked = v ?? false)),
      title: Text(widget.title),
      trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: widget.onDelete),
    );
  }
}
```

## Тема 1, задание 2. Использование ObjectKey

`lib/t1_2.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ObjectKeyScreen()));
class Task {
  String title;
  Task(this.title);
}
class ObjectKeyScreen extends StatefulWidget {
  const ObjectKeyScreen({super.key});
  @override
  State<ObjectKeyScreen> createState() => _ObjectKeyScreenState();
}
class _ObjectKeyScreenState extends State<ObjectKeyScreen> {
  final List<Task> _tasks = [Task('Купить молоко'), Task('Сдать лабораторную работу'), Task('Запустить сборку проекта')];
  int _counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ObjectKey')),
      body: Column(
        children: [
          Wrap(
            spacing: 8,
            children: [
              ElevatedButton(
                onPressed: () => setState(() => _tasks.first.title = 'Изменено ${++_counter}'),
                child: const Text('Мутировать первую'),
              ),
              ElevatedButton(
                onPressed: () => setState(() => _tasks.removeAt(0)),
                child: const Text('Удалить первую'),
              ),
              ElevatedButton(
                onPressed: () => setState(() => _tasks.add(Task('Новая задача ${++_counter}'))),
                child: const Text('Добавить'),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              children: [for (final t in _tasks) TaskTile(key: ObjectKey(t), task: t)],
            ),
          ),
        ],
      ),
    );
  }
}
class TaskTile extends StatefulWidget {
  final Task task;
  const TaskTile({super.key, required this.task});
  @override
  State<TaskTile> createState() => _TaskTileState();
}
class _TaskTileState extends State<TaskTile> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: _checked,
      onChanged: (v) => setState(() => _checked = v ?? false),
      title: Text(widget.task.title),
    );
  }
}
```

## Тема 1, задание 3. Список с перетаскиванием (ReorderableListView)

`lib/t1_3.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ReorderScreen()));
class ReorderScreen extends StatefulWidget {
  const ReorderScreen({super.key});
  @override
  State<ReorderScreen> createState() => _ReorderScreenState();
}
class _ReorderScreenState extends State<ReorderScreen> {
  final List<int> _ids = [1, 2, 3, 4, 5];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ReorderableListView')),
      body: ReorderableListView(
        onReorder: (oldIndex, newIndex) {
          setState(() {
            if (newIndex > oldIndex) newIndex -= 1;
            _ids.insert(newIndex, _ids.removeAt(oldIndex));
          });
        },
        children: [for (final id in _ids) ClickRow(key: ValueKey(id), id: id)],
      ),
    );
  }
}
class ClickRow extends StatefulWidget {
  final int id;
  const ClickRow({super.key, required this.id});
  @override
  State<ClickRow> createState() => _ClickRowState();
}
class _ClickRowState extends State<ClickRow> {
  int _clicks = 0;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('Пункт ${widget.id}'),
      subtitle: Text('Нажатий: $_clicks'),
      trailing: IconButton(icon: const Icon(Icons.add), onPressed: () => setState(() => _clicks++)),
    );
  }
}
```

## Тема 1, задание 4. Фильтрация с сохранением стейта

`lib/t1_4.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FilterScreen()));
class Task {
  final String id;
  final String title;
  const Task(this.id, this.title);
}
class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});
  @override
  State<FilterScreen> createState() => _FilterScreenState();
}
class _FilterScreenState extends State<FilterScreen> {
  final List<Task> _all = const [
    Task('1', 'Купить молоко'),
    Task('2', 'Купить хлеб'),
    Task('3', 'Сдать лабораторную работу'),
    Task('4', 'Запустить сборку проекта'),
    Task('5', 'Позвонить маме'),
  ];
  String _query = '';
  @override
  Widget build(BuildContext context) {
    final shown = _all.where((t) => t.title.toLowerCase().contains(_query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Фильтрация')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Поиск'),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: ListView(children: [for (final t in shown) FilterTile(key: ValueKey(t.id), task: t)]),
          ),
        ],
      ),
    );
  }
}
class FilterTile extends StatefulWidget {
  final Task task;
  const FilterTile({super.key, required this.task});
  @override
  State<FilterTile> createState() => _FilterTileState();
}
class _FilterTileState extends State<FilterTile> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: _checked,
      onChanged: (v) => setState(() => _checked = v ?? false),
      title: Text(widget.task.title),
    );
  }
}
```

## Тема 1, задание 5. Анимация удаления элемента (AnimatedList)

`lib/t1_5.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: AnimatedRemoveScreen()));
class Item {
  final int id;
  Item(this.id);
}
class AnimatedRemoveScreen extends StatefulWidget {
  const AnimatedRemoveScreen({super.key});
  @override
  State<AnimatedRemoveScreen> createState() => _AnimatedRemoveScreenState();
}
class _AnimatedRemoveScreenState extends State<AnimatedRemoveScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<Item> _items = [Item(1), Item(2), Item(3), Item(4)];
  int _nextId = 5;
  void _remove(int id) {
    final index = _items.indexWhere((e) => e.id == id);
    final removed = _items.removeAt(index);
    _listKey.currentState!.removeItem(
      index,
      (context, animation) => SizeTransition(
        key: ValueKey(removed.id),
        sizeFactor: animation,
        child: ListTile(title: Text('Элемент ${removed.id}'), tileColor: Colors.red.shade100),
      ),
    );
  }
  void _add() {
    _items.insert(0, Item(_nextId++));
    _listKey.currentState!.insertItem(0);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedList + ValueKey')),
      floatingActionButton: FloatingActionButton(onPressed: _add, child: const Icon(Icons.add)),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: _items.length,
        itemBuilder: (context, index, animation) {
          final item = _items[index];
          return SizeTransition(
            key: ValueKey(item.id),
            sizeFactor: animation,
            child: AnimatedTile(id: item.id, onDelete: () => _remove(item.id)),
          );
        },
      ),
    );
  }
}
class AnimatedTile extends StatefulWidget {
  final int id;
  final VoidCallback onDelete;
  const AnimatedTile({super.key, required this.id, required this.onDelete});
  @override
  State<AnimatedTile> createState() => _AnimatedTileState();
}
class _AnimatedTileState extends State<AnimatedTile> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(value: _checked, onChanged: (v) => setState(() => _checked = v ?? false)),
      title: Text('Элемент ${widget.id}'),
      trailing: IconButton(icon: const Icon(Icons.delete), onPressed: widget.onDelete),
    );
  }
}
```

## Тема 2, задание 1. Сброс секундомера

`lib/t2_1.dart`

```dart
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: StopwatchScreen()));
class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});
  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}
class _StopwatchScreenState extends State<StopwatchScreen> {
  Key _key = UniqueKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Сброс секундомера')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SecondsTimer(key: _key),
            ElevatedButton(onPressed: () => setState(() => _key = UniqueKey()), child: const Text('Сбросить')),
          ],
        ),
      ),
    );
  }
}
class SecondsTimer extends StatefulWidget {
  const SecondsTimer({super.key});
  @override
  State<SecondsTimer> createState() => _SecondsTimerState();
}
class _SecondsTimerState extends State<SecondsTimer> {
  int _seconds = 0;
  late final Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() => _seconds++));
  }
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => Text('$_seconds с', style: const TextStyle(fontSize: 48));
}
```

## Тема 2, задание 2. Перезапуск AnimatedSwitcher

`lib/t2_2.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SwitcherScreen()));
class SwitcherScreen extends StatefulWidget {
  const SwitcherScreen({super.key});
  @override
  State<SwitcherScreen> createState() => _SwitcherScreenState();
}
class _SwitcherScreenState extends State<SwitcherScreen> {
  final List<IconData> _icons = [Icons.favorite, Icons.star, Icons.bolt, Icons.cloud];
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedSwitcher + UniqueKey')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              transitionBuilder: (child, animation) => RotationTransition(
                turns: Tween<double>(begin: 0.5, end: 1).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: Icon(_icons[_index], key: UniqueKey(), size: 96, color: Colors.deepPurple),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _index = (_index + 1) % _icons.length),
              child: const Text('Сменить иконку'),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Тема 2, задание 3. Очистка поля ввода без контроллера

`lib/t2_3.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ClearFieldScreen()));
class ClearFieldScreen extends StatefulWidget {
  const ClearFieldScreen({super.key});
  @override
  State<ClearFieldScreen> createState() => _ClearFieldScreenState();
}
class _ClearFieldScreenState extends State<ClearFieldScreen> {
  Key _fieldKey = UniqueKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Очистка TextField без контроллера')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(key: _fieldKey, decoration: const InputDecoration(labelText: 'Введите текст')),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: () => setState(() => _fieldKey = UniqueKey()), child: const Text('Очистить')),
          ],
        ),
      ),
    );
  }
}
```

## Тема 2, задание 4. Сравнение производительности ValueKey и UniqueKey

`lib/t2_4.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PerformanceScreen()));
int createdStates = 0;
class PerformanceScreen extends StatefulWidget {
  const PerformanceScreen({super.key});
  @override
  State<PerformanceScreen> createState() => _PerformanceScreenState();
}
class _PerformanceScreenState extends State<PerformanceScreen> {
  bool _useUnique = false;
  String _result = 'Нажмите «Перерисовать»';
  void _rebuild() {
    createdStates = 0;
    final sw = Stopwatch()..start();
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sw.stop();
      setState(() => _result = '${_useUnique ? 'UniqueKey' : 'ValueKey'}: ${sw.elapsedMilliseconds} мс, создано State: $createdStates');
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ValueKey против UniqueKey')),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Генерировать UniqueKey в build()'),
            value: _useUnique,
            onChanged: (v) => setState(() => _useUnique = v),
          ),
          ElevatedButton(onPressed: _rebuild, child: const Text('Перерисовать')),
          Text(_result),
          Expanded(
            child: ListView(
              children: [for (int i = 0; i < 500; i++) HeavyTile(key: _useUnique ? UniqueKey() : ValueKey(i), index: i)],
            ),
          ),
        ],
      ),
    );
  }
}
class HeavyTile extends StatefulWidget {
  final int index;
  const HeavyTile({super.key, required this.index});
  @override
  State<HeavyTile> createState() => _HeavyTileState();
}
class _HeavyTileState extends State<HeavyTile> {
  @override
  void initState() {
    super.initState();
    createdStates++;
  }
  @override
  Widget build(BuildContext context) => ListTile(title: Text('Элемент ${widget.index}'));
}
```

## Тема 2, задание 5. Сброс видеоплеера

`lib/t2_5.dart`

```dart
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PlayerScreen()));
class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});
  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}
class _PlayerScreenState extends State<PlayerScreen> {
  Key _sessionKey = UniqueKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Сброс видеоплеера')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            PlayerSession(key: _sessionKey),
            ElevatedButton(onPressed: () => setState(() => _sessionKey = UniqueKey()), child: const Text('Перезапустить сессию')),
          ],
        ),
      ),
    );
  }
}
class PlayerSession extends StatefulWidget {
  const PlayerSession({super.key});
  @override
  State<PlayerSession> createState() => _PlayerSessionState();
}
class _PlayerSessionState extends State<PlayerSession> {
  static const int _total = 30;
  int _position = 0;
  bool _playing = true;
  late final Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_playing && _position < _total) setState(() => _position++);
    });
  }
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('$_position / $_total с', style: const TextStyle(color: Colors.white)),
          LinearProgressIndicator(value: _position / _total),
          IconButton(
            color: Colors.white,
            icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
            onPressed: () => setState(() => _playing = !_playing),
          ),
        ],
      ),
    );
  }
}
```

## Тема 3, задание 1. Валидация формы регистрации

`lib/t3_1.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: RegistrationScreen()));
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}
class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Регистрация')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Имя'),
                validator: (v) => (v == null || v.trim().length < 2) ? 'Минимум 2 символа' : null,
              ),
              TextFormField(
                controller: _email,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) => (v == null || !v.contains('@')) ? 'Некорректный email' : null,
              ),
              TextFormField(
                controller: _password,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Пароль'),
                validator: (v) => (v == null || v.length < 6) ? 'Минимум 6 символов' : null,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Регистрация успешна')));
                  }
                },
                child: const Text('Зарегистрироваться'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

## Тема 3, задание 2. Всплывающая подсказка (Coach Mark)

`lib/t3_2.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CoachMarkScreen()));
class CoachMarkScreen extends StatefulWidget {
  const CoachMarkScreen({super.key});
  @override
  State<CoachMarkScreen> createState() => _CoachMarkScreenState();
}
class _CoachMarkScreenState extends State<CoachMarkScreen> {
  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _buttonKey = GlobalKey();
  Rect? _target;
  void _show() {
    final stackBox = _stackKey.currentContext!.findRenderObject() as RenderBox;
    final box = _buttonKey.currentContext!.findRenderObject() as RenderBox;
    final topLeft = stackBox.globalToLocal(box.localToGlobal(Offset.zero));
    setState(() => _target = topLeft & box.size);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coach Mark')),
      body: Stack(
        key: _stackKey,
        children: [
          Center(child: ElevatedButton(key: _buttonKey, onPressed: _show, child: const Text('Целевая кнопка'))),
          if (_target != null)
            Positioned(
              left: _target!.center.dx - 90,
              top: _target!.top - 80,
              width: 180,
              child: GestureDetector(
                onTap: () => setState(() => _target = null),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(8)),
                      child: const Text('Нажмите сюда', style: TextStyle(color: Colors.white)),
                    ),
                    const Icon(Icons.arrow_drop_down, size: 36, color: Colors.black87),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
```

## Тема 3, задание 3. Перемещение между Row и Column

`lib/t3_3.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: MoveCounterScreen()));
class MoveCounterScreen extends StatefulWidget {
  const MoveCounterScreen({super.key});
  @override
  State<MoveCounterScreen> createState() => _MoveCounterScreenState();
}
class _MoveCounterScreenState extends State<MoveCounterScreen> {
  final GlobalKey _counterKey = GlobalKey();
  bool _horizontal = true;
  @override
  Widget build(BuildContext context) {
    final counter = ClickCounter(key: _counterKey);
    return Scaffold(
      appBar: AppBar(title: const Text('Row ↔ Column')),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: _horizontal
                  ? Row(mainAxisSize: MainAxisSize.min, children: [const Text('Слева '), counter, const Text(' справа')])
                  : Column(mainAxisSize: MainAxisSize.min, children: [const Text('Сверху'), counter, const Text('снизу')]),
            ),
          ),
          ElevatedButton(onPressed: () => setState(() => _horizontal = !_horizontal), child: const Text('Переместить счётчик')),
        ],
      ),
    );
  }
}
class ClickCounter extends StatefulWidget {
  const ClickCounter({super.key});
  @override
  State<ClickCounter> createState() => _ClickCounterState();
}
class _ClickCounterState extends State<ClickCounter> {
  int _score = 0;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: () => setState(() => _score++), child: Text('Очки: $_score'));
  }
}
```

## Тема 3, задание 4. Снятие скриншота виджета

`lib/t3_4.dart`

```dart
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
void main() => runApp(const MaterialApp(home: ScreenshotScreen()));
class ScreenshotScreen extends StatefulWidget {
  const ScreenshotScreen({super.key});
  @override
  State<ScreenshotScreen> createState() => _ScreenshotScreenState();
}
class _ScreenshotScreenState extends State<ScreenshotScreen> {
  final GlobalKey _boundaryKey = GlobalKey();
  Uint8List? _png;
  int _rawLength = 0;
  Future<void> _capture() async {
    final boundary = _boundaryKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2);
    final raw = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    setState(() {
      _rawLength = raw!.lengthInBytes;
      _png = png!.buffer.asUint8List();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Скриншот виджета')),
      body: Column(
        children: [
          RepaintBoundary(
            key: _boundaryKey,
            child: Container(
              width: 240,
              height: 120,
              alignment: Alignment.center,
              decoration: const BoxDecoration(gradient: LinearGradient(colors: [Colors.orange, Colors.pink])),
              child: const Text('Снимаемый виджет', style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
          ),
          ElevatedButton(onPressed: _capture, child: const Text('Сделать снимок')),
          if (_png != null) ...[Text('Байт пикселей RGBA: $_rawLength'), Image.memory(_png!, width: 240)],
        ],
      ),
    );
  }
}
```

## Тема 3, задание 5. Эксперимент с дублированием GlobalKey

`lib/t3_5.dart`

```dart
import 'package:flutter/material.dart';
final ValueNotifier<String> lastError = ValueNotifier<String>('Ошибок нет');
void main() {
  FlutterError.onError = (details) {
    lastError.value = details.exceptionAsString();
    FlutterError.presentError(details);
  };
  runApp(const MaterialApp(home: DuplicateKeyScreen()));
}
class DuplicateKeyScreen extends StatefulWidget {
  const DuplicateKeyScreen({super.key});
  @override
  State<DuplicateKeyScreen> createState() => _DuplicateKeyScreenState();
}
class _DuplicateKeyScreenState extends State<DuplicateKeyScreen> {
  final GlobalKey _sharedKey = GlobalKey();
  bool _duplicate = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Дублирование GlobalKey')),
      body: Column(
        children: [
          ElevatedButton(onPressed: () => setState(() => _duplicate = true), child: const Text('Создать дубликат')),
          ValueListenableBuilder<String>(valueListenable: lastError, builder: (context, value, _) => Text(value, maxLines: 6)),
          if (_duplicate) ...[
            Container(key: _sharedKey, height: 40, color: Colors.red),
            Container(key: _sharedKey, height: 40, color: Colors.blue),
          ],
        ],
      ),
    );
  }
}
```

## Тема 4, задание 1. Сохранение скролла в двух табах

`lib/t4_1.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: TwoTabsScreen()));
class TwoTabsScreen extends StatelessWidget {
  const TwoTabsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(title: const Text('PageStorageKey'), bottom: const TabBar(tabs: [Tab(text: 'Первая'), Tab(text: 'Вторая')])),
        body: TabBarView(
          children: [
            ListView.builder(
              key: const PageStorageKey<String>('first_tab'),
              itemCount: 100,
              itemBuilder: (context, i) => ListTile(title: Text('Первая вкладка: $i')),
            ),
            ListView.builder(
              key: const PageStorageKey<String>('second_tab'),
              itemCount: 100,
              itemBuilder: (context, i) => ListTile(title: Text('Вторая вкладка: $i')),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Тема 4, задание 2. Изоляция вложенного скролла

`lib/t4_2.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: NestedScrollScreen()));
class NestedScrollScreen extends StatelessWidget {
  const NestedScrollScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Вложенный скролл')),
      body: ListView.builder(
        key: const PageStorageKey<String>('vertical_list'),
        itemCount: 30,
        itemBuilder: (context, i) {
          if (i != 3) return ListTile(title: Text('Строка $i'));
          return SizedBox(
            height: 120,
            child: ListView.builder(
              key: const PageStorageKey<String>('horizontal_carousel'),
              scrollDirection: Axis.horizontal,
              itemCount: 40,
              itemBuilder: (context, j) => Container(
                width: 100,
                margin: const EdgeInsets.all(8),
                color: Colors.primaries[j % Colors.primaries.length],
                alignment: Alignment.center,
                child: Text('$j'),
              ),
            ),
          );
        },
      ),
    );
  }
}
```

## Тема 4, задание 3. Оборачивание через KeyedSubtree

`lib/t4_3.dart`

```dart
import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: KeyedSubtreeScreen()));
class ThirdPartyChart extends StatelessWidget {
  final int seed;
  const ThirdPartyChart(this.seed);
  @override
  Widget build(BuildContext context) {
    final r = Random(seed);
    return SizedBox(height: 80, child: CustomPaint(painter: _BarsPainter([for (int i = 0; i < 8; i++) r.nextDouble()])));
  }
}
class _BarsPainter extends CustomPainter {
  final List<double> values;
  _BarsPainter(this.values);
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width / values.length;
    for (int i = 0; i < values.length; i++) {
      canvas.drawRect(Rect.fromLTWH(i * w + 2, size.height * (1 - values[i]), w - 4, size.height * values[i]), Paint()..color = Colors.teal);
    }
  }
  @override
  bool shouldRepaint(covariant _BarsPainter old) => old.values != values;
}
class KeyedSubtreeScreen extends StatefulWidget {
  const KeyedSubtreeScreen({super.key});
  @override
  State<KeyedSubtreeScreen> createState() => _KeyedSubtreeScreenState();
}
class _KeyedSubtreeScreenState extends State<KeyedSubtreeScreen> {
  final List<int> _ids = [1, 2, 3, 4];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KeyedSubtree')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _ids.add(_ids.removeAt(0))),
        child: const Icon(Icons.swap_vert),
      ),
      body: ListView(
        children: [
          for (final id in _ids)
            KeyedSubtree(
              key: ValueKey(id),
              child: Card(child: ListTile(title: Text('График $id'), subtitle: ThirdPartyChart(id))),
            ),
        ],
      ),
    );
  }
}
```

## Тема 4, задание 4. Программное чтение из PageStorage

`lib/t4_4.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ReadStorageScreen()));
class ReadStorageScreen extends StatefulWidget {
  const ReadStorageScreen({super.key});
  @override
  State<ReadStorageScreen> createState() => _ReadStorageScreenState();
}
class _ReadStorageScreenState extends State<ReadStorageScreen> {
  String _info = 'Прокрутите список и нажмите кнопку';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        key: const PageStorageKey<String>('catalog_scroll'),
        slivers: [
          SliverAppBar(
            pinned: true,
            title: Text(_info),
            actions: [
              Builder(
                builder: (innerContext) => IconButton(
                  icon: const Icon(Icons.download),
                  onPressed: () {
                    final saved = PageStorage.of(innerContext).readState(innerContext);
                    setState(() => _info = 'Сохранено: $saved');
                  },
                ),
              ),
            ],
          ),
          SliverList(delegate: SliverChildBuilderDelegate((context, i) => ListTile(title: Text('Товар #$i')), childCount: 200)),
        ],
      ),
    );
  }
}
```

## Тема 4, задание 5. Сброс сохранённой позиции

`lib/t4_5.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ResetStorageScreen()));
class ResetStorageScreen extends StatefulWidget {
  const ResetStorageScreen({super.key});
  @override
  State<ResetStorageScreen> createState() => _ResetStorageScreenState();
}
class _ResetStorageScreenState extends State<ResetStorageScreen> {
  final ScrollController _controller = ScrollController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        key: const PageStorageKey<String>('reset_scroll'),
        controller: _controller,
        slivers: [
          SliverAppBar(
            pinned: true,
            title: const Text('Сброс позиции'),
            actions: [
              Builder(
                builder: (innerContext) => TextButton(
                  onPressed: () {
                    PageStorage.of(innerContext).writeState(innerContext, 0.0);
                    _controller.jumpTo(0);
                  },
                  child: const Text('В начало', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
          SliverList(delegate: SliverChildBuilderDelegate((context, i) => ListTile(title: Text('Строка $i')), childCount: 200)),
        ],
      ),
    );
  }
}
```

## Смешанное задание 1. Список чекбоксов покупок

`lib/m01.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ShoppingScreen()));
class Item {
  final String id;
  final String name;
  Item(this.id, this.name);
}
class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});
  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}
class _ShoppingScreenState extends State<ShoppingScreen> {
  final List<Item> _items = [Item('a', 'Молоко'), Item('b', 'Хлеб'), Item('c', 'Сыр'), Item('d', 'Яйца'), Item('e', 'Масло')];
  final Set<String> _done = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Покупки'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => setState(() {
              _items.removeWhere((e) => _done.contains(e.id));
              _done.clear();
            }),
          ),
        ],
      ),
      body: ListView(
        children: [
          for (final item in _items)
            BuyTile(key: ValueKey(item.id), item: item, onChanged: (v) => v ? _done.add(item.id) : _done.remove(item.id)),
        ],
      ),
    );
  }
}
class BuyTile extends StatefulWidget {
  final Item item;
  final void Function(bool) onChanged;
  const BuyTile({super.key, required this.item, required this.onChanged});
  @override
  State<BuyTile> createState() => _BuyTileState();
}
class _BuyTileState extends State<BuyTile> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: _checked,
      title: Text(widget.item.name),
      onChanged: (v) {
        setState(() => _checked = v ?? false);
        widget.onChanged(_checked);
      },
    );
  }
}
```

## Смешанное задание 2. Сортируемые таймеры

`lib/m02.dart`

```dart
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SortableTimers()));
class Watch {
  final int id;
  int seconds;
  Watch(this.id, this.seconds);
}
class SortableTimers extends StatefulWidget {
  const SortableTimers({super.key});
  @override
  State<SortableTimers> createState() => _SortableTimersState();
}
class _SortableTimersState extends State<SortableTimers> {
  final List<Watch> _watches = [Watch(1, 30), Watch(2, 10), Watch(3, 20)];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Секундомеры')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _watches.sort((a, b) => a.seconds.compareTo(b.seconds))),
        child: const Icon(Icons.sort),
      ),
      body: Column(children: [for (final w in _watches) WatchCard(key: ValueKey(w.id), watch: w)]),
    );
  }
}
class WatchCard extends StatefulWidget {
  final Watch watch;
  const WatchCard({super.key, required this.watch});
  @override
  State<WatchCard> createState() => _WatchCardState();
}
class _WatchCardState extends State<WatchCard> {
  Timer? _timer;
  void _toggle() {
    if (_timer != null) {
      _timer!.cancel();
      setState(() => _timer = null);
    } else {
      setState(() => _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() => widget.watch.seconds++)));
    }
  }
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text('Таймер ${widget.watch.id}: ${widget.watch.seconds} с'),
        trailing: IconButton(icon: Icon(_timer == null ? Icons.play_arrow : Icons.pause), onPressed: _toggle),
      ),
    );
  }
}
```

## Смешанное задание 3. Поля ввода с масками телефонов

`lib/m03.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ContactsForm()));
class ContactsForm extends StatefulWidget {
  const ContactsForm({super.key});
  @override
  State<ContactsForm> createState() => _ContactsFormState();
}
class _ContactsFormState extends State<ContactsForm> {
  final List<int> _ids = [1, 2, 3];
  int _next = 4;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Контакты')),
      floatingActionButton: FloatingActionButton(onPressed: () => setState(() => _ids.add(_next++)), child: const Icon(Icons.add)),
      body: ListView(
        children: [for (final id in _ids) PhoneRow(key: ValueKey(id), id: id, onRemove: () => setState(() => _ids.remove(id)))],
      ),
    );
  }
}
class PhoneRow extends StatefulWidget {
  final int id;
  final VoidCallback onRemove;
  const PhoneRow({super.key, required this.id, required this.onRemove});
  @override
  State<PhoneRow> createState() => _PhoneRowState();
}
class _PhoneRowState extends State<PhoneRow> {
  final TextEditingController _controller = TextEditingController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  String _mask(String digits) {
    final d = digits.replaceAll(RegExp(r'\D'), '');
    final b = StringBuffer();
    for (int i = 0; i < d.length && i < 11; i++) {
      if (i == 1) b.write(' (');
      if (i == 4) b.write(') ');
      if (i == 7 || i == 9) b.write('-');
      b.write(d[i]);
    }
    return b.toString();
  }
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: TextField(
        controller: _controller,
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(labelText: 'Телефон ${widget.id}'),
        onChanged: (v) {
          final m = _mask(v);
          if (m != v) {
            _controller.value = TextEditingValue(text: m, selection: TextSelection.collapsed(offset: m.length));
          }
        },
      ),
      trailing: IconButton(icon: const Icon(Icons.close), onPressed: widget.onRemove),
    );
  }
}
```

## Смешанное задание 4. Рейтинг карточек со звёздами

`lib/m04.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: RatingCatalog()));
class Product {
  final int id;
  final String name;
  final String category;
  const Product(this.id, this.name, this.category);
}
class RatingCatalog extends StatefulWidget {
  const RatingCatalog({super.key});
  @override
  State<RatingCatalog> createState() => _RatingCatalogState();
}
class _RatingCatalogState extends State<RatingCatalog> {
  final List<Product> _all = const [
    Product(1, 'Ноутбук', 'Техника'),
    Product(2, 'Телефон', 'Техника'),
    Product(3, 'Футболка', 'Одежда'),
    Product(4, 'Куртка', 'Одежда'),
    Product(5, 'Наушники', 'Техника'),
  ];
  String? _category;
  @override
  Widget build(BuildContext context) {
    final shown = _all.where((p) => _category == null || p.category == _category).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Каталог с рейтингом')),
      body: Column(
        children: [
          Wrap(
            spacing: 8,
            children: [
              for (final c in [null, 'Техника', 'Одежда'])
                ChoiceChip(label: Text(c ?? 'Все'), selected: _category == c, onSelected: (_) => setState(() => _category = c)),
            ],
          ),
          Expanded(child: ListView(children: [for (final p in shown) StarCard(key: ValueKey(p.id), product: p)])),
        ],
      ),
    );
  }
}
class StarCard extends StatefulWidget {
  final Product product;
  const StarCard({super.key, required this.product});
  @override
  State<StarCard> createState() => _StarCardState();
}
class _StarCardState extends State<StarCard> {
  int _stars = 0;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(widget.product.name),
        subtitle: Row(
          children: [
            for (int i = 1; i <= 5; i++)
              GestureDetector(onTap: () => setState(() => _stars = i), child: Icon(i <= _stars ? Icons.star : Icons.star_border, color: Colors.amber)),
          ],
        ),
      ),
    );
  }
}
```

## Смешанное задание 5. Список раскрывающихся аккордеонов

`lib/m05.dart`

```dart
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
```

## Смешанное задание 6. Цветные карточки с анимацией

`lib/m06.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ColorBlocks()));
class ColorBlocks extends StatefulWidget {
  const ColorBlocks({super.key});
  @override
  State<ColorBlocks> createState() => _ColorBlocksState();
}
class _ColorBlocksState extends State<ColorBlocks> {
  final List<int> _ids = [0, 1, 2, 3];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Цветные блоки')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() {
          final first = _ids.first;
          _ids[0] = _ids.last;
          _ids[_ids.length - 1] = first;
        }),
        child: const Icon(Icons.swap_vert),
      ),
      body: Column(children: [for (final id in _ids) AnimBlock(key: ValueKey(id), id: id)]),
    );
  }
}
class AnimBlock extends StatefulWidget {
  final int id;
  const AnimBlock({super.key, required this.id});
  @override
  State<AnimBlock> createState() => _AnimBlockState();
}
class _AnimBlockState extends State<AnimBlock> {
  bool _big = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _big = !_big),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        height: _big ? 140 : 70,
        margin: const EdgeInsets.all(6),
        alignment: Alignment.center,
        color: Colors.primaries[widget.id * 4],
        child: Text('Блок ${widget.id}'),
      ),
    );
  }
}
```

## Смешанное задание 7. Индикатор ввода символов

`lib/m07.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CounterForm()));
class CounterForm extends StatefulWidget {
  const CounterForm({super.key});
  @override
  State<CounterForm> createState() => _CounterFormState();
}
class _CounterFormState extends State<CounterForm> {
  final List<int> _ids = [1, 2];
  int _next = 3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Поля с счётчиком')),
      floatingActionButton: FloatingActionButton(onPressed: () => setState(() => _ids.insert(0, _next++)), child: const Icon(Icons.add)),
      body: ListView(children: [for (final id in _ids) LimitedField(key: ValueKey(id), id: id)]),
    );
  }
}
class LimitedField extends StatefulWidget {
  final int id;
  const LimitedField({super.key, required this.id});
  @override
  State<LimitedField> createState() => _LimitedFieldState();
}
class _LimitedFieldState extends State<LimitedField> {
  static const int _max = 50;
  final TextEditingController _controller = TextEditingController();
  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: TextField(
        controller: _controller,
        maxLength: _max,
        decoration: InputDecoration(labelText: 'Поле ${widget.id}', helperText: 'Осталось: ${_max - _controller.text.length}'),
      ),
    );
  }
}
```

## Смешанное задание 8. Радио-группа с кастомным выбором

`lib/m08.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CartScreen()));
class Address {
  final int id;
  final String text;
  Address(this.id, this.text);
}
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}
class _CartScreenState extends State<CartScreen> {
  final List<Address> _addresses = [Address(1, 'Москва, Ленина 1'), Address(2, 'Казань, Баумана 5'), Address(3, 'Пермь, Мира 10')];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Доставка')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _addresses.add(_addresses.removeAt(0))),
        child: const Icon(Icons.swap_vert),
      ),
      body: ListView(children: [for (final a in _addresses) DeliveryCard(key: ValueKey(a.id), address: a)]),
    );
  }
}
class DeliveryCard extends StatefulWidget {
  final Address address;
  const DeliveryCard({super.key, required this.address});
  @override
  State<DeliveryCard> createState() => _DeliveryCardState();
}
class _DeliveryCardState extends State<DeliveryCard> {
  String _method = 'Курьер';
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(title: Text(widget.address.text)),
          for (final m in ['Курьер', 'Самовывоз', 'Почта'])
            RadioListTile<String>(title: Text(m), value: m, groupValue: _method, onChanged: (v) => setState(() => _method = v!)),
        ],
      ),
    );
  }
}
```

## Смешанное задание 9. Плеер аудио-семплов

`lib/m09.dart`

```dart
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SamplesScreen()));
class Sample {
  final int id;
  final String name;
  Sample(this.id, this.name);
}
class SamplesScreen extends StatefulWidget {
  const SamplesScreen({super.key});
  @override
  State<SamplesScreen> createState() => _SamplesScreenState();
}
class _SamplesScreenState extends State<SamplesScreen> {
  final List<Sample> _samples = [Sample(1, 'Бит'), Sample(2, 'Бас'), Sample(3, 'Синтезатор'), Sample(4, 'Вокал')];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Аудио-семплы'),
        actions: [IconButton(icon: const Icon(Icons.delete), onPressed: () => setState(() => _samples.removeAt(0)))],
      ),
      body: ListView(children: [for (final s in _samples) SampleTile(key: ValueKey(s.id), sample: s)]),
    );
  }
}
class SampleTile extends StatefulWidget {
  final Sample sample;
  const SampleTile({super.key, required this.sample});
  @override
  State<SampleTile> createState() => _SampleTileState();
}
class _SampleTileState extends State<SampleTile> {
  double _progress = 0;
  Timer? _timer;
  void _play() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 200), (t) {
      if (_progress >= 1) {
        t.cancel();
      } else {
        setState(() => _progress += 0.05);
      }
    });
  }
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.sample.name),
      subtitle: LinearProgressIndicator(value: _progress.clamp(0, 1)),
      trailing: IconButton(icon: const Icon(Icons.play_arrow), onPressed: _play),
    );
  }
}
```

## Смешанное задание 10. Кастомный переключатель Switch

`lib/m10.dart`

```dart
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
```

## Смешанное задание 11. Перетаскивание треков в плейлисте

`lib/m11.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PlaylistScreen()));
class Track {
  final int id;
  final String title;
  Track(this.id, this.title);
}
class PlaylistScreen extends StatefulWidget {
  const PlaylistScreen({super.key});
  @override
  State<PlaylistScreen> createState() => _PlaylistScreenState();
}
class _PlaylistScreenState extends State<PlaylistScreen> {
  final List<Track> _tracks = [for (int i = 1; i <= 6; i++) Track(i, 'Песня $i')];
  int _current = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Играет: Песня $_current')),
      body: ReorderableListView(
        onReorder: (o, n) => setState(() {
          if (n > o) n -= 1;
          _tracks.insert(n, _tracks.removeAt(o));
        }),
        children: [
          for (final t in _tracks)
            ListTile(
              key: ValueKey(t.id),
              leading: Icon(t.id == _current ? Icons.volume_up : Icons.music_note),
              title: Text(t.title),
              onTap: () => setState(() => _current = t.id),
            ),
        ],
      ),
    );
  }
}
```

## Смешанное задание 12. Канбан-доска

`lib/m12.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: KanbanScreen()));
class Task {
  final int id;
  final String title;
  int likes = 0;
  Task(this.id, this.title);
}
class KanbanScreen extends StatefulWidget {
  const KanbanScreen({super.key});
  @override
  State<KanbanScreen> createState() => _KanbanScreenState();
}
class _KanbanScreenState extends State<KanbanScreen> {
  final List<Task> _doing = [Task(1, 'Дизайн'), Task(2, 'Вёрстка'), Task(3, 'Тесты')];
  final List<Task> _done = [Task(4, 'Анализ')];
  void _move(Task t, List<Task> to) {
    setState(() {
      _doing.remove(t);
      _done.remove(t);
      to.add(t);
    });
  }
  Widget _column(String title, List<Task> list) {
    return Expanded(
      child: DragTarget<Task>(
        onAcceptWithDetails: (d) => _move(d.data, list),
        builder: (context, candidates, rejected) => Container(
          margin: const EdgeInsets.all(8),
          color: candidates.isEmpty ? Colors.grey.shade200 : Colors.green.shade100,
          child: Column(
            children: [
              Text(title, style: const TextStyle(fontSize: 18)),
              for (final t in list)
                LongPressDraggable<Task>(
                  key: ValueKey(t.id),
                  data: t,
                  feedback: Material(child: SizedBox(width: 140, child: Card(child: ListTile(title: Text(t.title))))),
                  childWhenDragging: const Opacity(opacity: 0.3, child: Card(child: ListTile(title: Text('...')))),
                  child: Card(
                    child: ListTile(
                      title: Text(t.title),
                      subtitle: Text('Лайков: ${t.likes}'),
                      onTap: () => setState(() => t.likes++),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Канбан')),
      body: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [_column('В работе', _doing), _column('Готово', _done)]),
    );
  }
}
```

## Смешанное задание 13. Список с удалением свайпом (Dismissible)

`lib/m13.dart`

```dart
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
```

## Смешанное задание 14. Пакетное удаление выбранных строк

`lib/m14.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: BatchDeleteScreen()));
class BatchDeleteScreen extends StatefulWidget {
  const BatchDeleteScreen({super.key});
  @override
  State<BatchDeleteScreen> createState() => _BatchDeleteScreenState();
}
class _BatchDeleteScreenState extends State<BatchDeleteScreen> {
  final List<int> _ids = [for (int i = 1; i <= 12; i++) i];
  final Set<int> _selected = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Выбрано: ${_selected.length}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => setState(() {
              _ids.removeWhere(_selected.contains);
              _selected.clear();
            }),
          ),
        ],
      ),
      body: ListView(
        children: [
          for (final id in _ids)
            SelectRow(key: ValueKey(id), id: id, onSelect: (v) => setState(() => v ? _selected.add(id) : _selected.remove(id))),
        ],
      ),
    );
  }
}
class SelectRow extends StatefulWidget {
  final int id;
  final void Function(bool) onSelect;
  const SelectRow({super.key, required this.id, required this.onSelect});
  @override
  State<SelectRow> createState() => _SelectRowState();
}
class _SelectRowState extends State<SelectRow> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: _checked,
      title: Text('Позиция ${widget.id}'),
      onChanged: (v) {
        setState(() => _checked = v ?? false);
        widget.onSelect(_checked);
      },
    );
  }
}
```

## Смешанное задание 15. Двумерная сетка с перестановкой плиток

`lib/m15.dart`

```dart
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
```

## Смешанное задание 16. Сортировка каталога по 3 критериям

`lib/m16.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SortCatalog()));
class Product {
  final int id;
  final String name;
  final double price;
  final double rating;
  final int year;
  const Product(this.id, this.name, this.price, this.rating, this.year);
}
class SortCatalog extends StatefulWidget {
  const SortCatalog({super.key});
  @override
  State<SortCatalog> createState() => _SortCatalogState();
}
class _SortCatalogState extends State<SortCatalog> {
  final List<Product> _items = const [
    Product(1, 'Телефон', 500, 4.5, 2023),
    Product(2, 'Планшет', 700, 4.1, 2021),
    Product(3, 'Часы', 200, 4.8, 2024),
    Product(4, 'Колонка', 100, 3.9, 2022),
  ];
  String _mode = 'price';
  List<Product> get _sorted {
    final list = [..._items];
    if (_mode == 'price') list.sort((a, b) => a.price.compareTo(b.price));
    if (_mode == 'rating') list.sort((a, b) => b.rating.compareTo(a.rating));
    if (_mode == 'year') list.sort((a, b) => b.year.compareTo(a.year));
    return list;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Сортировка')),
      body: Column(
        children: [
          Wrap(
            spacing: 8,
            children: [
              for (final m in {'price': 'Цена', 'rating': 'Рейтинг', 'year': 'Новизна'}.entries)
                ChoiceChip(label: Text(m.value), selected: _mode == m.key, onSelected: (_) => setState(() => _mode = m.key)),
            ],
          ),
          Expanded(child: ListView(children: [for (final p in _sorted) FavTile(key: ValueKey(p.id), product: p)])),
        ],
      ),
    );
  }
}
class FavTile extends StatefulWidget {
  final Product product;
  const FavTile({super.key, required this.product});
  @override
  State<FavTile> createState() => _FavTileState();
}
class _FavTileState extends State<FavTile> {
  bool _fav = false;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.product.name),
      subtitle: Text('${widget.product.price} ₽, ${widget.product.rating}, ${widget.product.year}'),
      trailing: IconButton(icon: Icon(_fav ? Icons.favorite : Icons.favorite_border), onPressed: () => setState(() => _fav = !_fav)),
    );
  }
}
```

## Смешанное задание 17. Анимированное добавление строки в начало

`lib/m17.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: InsertTopScreen()));
class InsertTopScreen extends StatefulWidget {
  const InsertTopScreen({super.key});
  @override
  State<InsertTopScreen> createState() => _InsertTopScreenState();
}
class _InsertTopScreenState extends State<InsertTopScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<int> _ids = [3, 2, 1];
  int _next = 4;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Добавление в начало')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _ids.insert(0, _next++);
          _listKey.currentState!.insertItem(0, duration: const Duration(milliseconds: 400));
        },
        child: const Icon(Icons.add),
      ),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: _ids.length,
        itemBuilder: (context, i, animation) => SizeTransition(
          key: ValueKey(_ids[i]),
          sizeFactor: animation,
          child: CounterRow(id: _ids[i]),
        ),
      ),
    );
  }
}
class CounterRow extends StatefulWidget {
  final int id;
  const CounterRow({super.key, required this.id});
  @override
  State<CounterRow> createState() => _CounterRowState();
}
class _CounterRowState extends State<CounterRow> {
  int _n = 0;
  @override
  Widget build(BuildContext context) {
    return ListTile(title: Text('Элемент ${widget.id}: $_n'), trailing: IconButton(icon: const Icon(Icons.add), onPressed: () => setState(() => _n++)));
  }
}
```

## Смешанное задание 18. Многоуровневый древовидный список

`lib/m18.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: TreeScreen()));
class Node {
  final String name;
  final List<Node> children;
  Node(this.name, [this.children = const []]);
}
class TreeScreen extends StatelessWidget {
  const TreeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final roots = [
      Node('Электроника', [Node('Телефоны', [Node('Android'), Node('iOS')]), Node('Ноутбуки')]),
      Node('Одежда', [Node('Мужская'), Node('Женская', [Node('Платья')])]),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Каталог категорий')),
      body: ListView(children: [for (final n in roots) TreeNode(key: ObjectKey(n), node: n, depth: 0)]),
    );
  }
}
class TreeNode extends StatefulWidget {
  final Node node;
  final int depth;
  const TreeNode({super.key, required this.node, required this.depth});
  @override
  State<TreeNode> createState() => _TreeNodeState();
}
class _TreeNodeState extends State<TreeNode> {
  bool _open = false;
  @override
  Widget build(BuildContext context) {
    final n = widget.node;
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.only(left: 16.0 + widget.depth * 24),
          leading: Icon(n.children.isEmpty ? Icons.description : (_open ? Icons.folder_open : Icons.folder)),
          title: Text(n.name),
          onTap: n.children.isEmpty ? null : () => setState(() => _open = !_open),
        ),
        if (_open) for (final c in n.children) TreeNode(key: ObjectKey(c), node: c, depth: widget.depth + 1),
      ],
    );
  }
}
```

## Смешанное задание 19. Карусель промо-баннеров с автопрокруткой

`lib/m19.dart`

```dart
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: BannerScreen()));
class Banner1 {
  final int id;
  final String text;
  Banner1(this.id, this.text);
}
class BannerScreen extends StatefulWidget {
  const BannerScreen({super.key});
  @override
  State<BannerScreen> createState() => _BannerScreenState();
}
class _BannerScreenState extends State<BannerScreen> {
  final PageController _controller = PageController();
  List<Banner1> _banners = [for (int i = 1; i <= 4; i++) Banner1(i, 'Баннер $i')];
  int _version = 1;
  Timer? _timer;
  int _index = 0;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      _index = (_index + 1) % _banners.length;
      _controller.animateToPage(_index, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    });
  }
  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Данные v$_version'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() {
              _version++;
              _banners = [for (int i = 1; i <= 4; i++) Banner1(i, 'Баннер $i (v$_version)')];
            }),
          ),
        ],
      ),
      body: PageView(
        controller: _controller,
        onPageChanged: (i) => _index = i,
        children: [for (final b in _banners) Container(key: ValueKey(b.id), color: Colors.primaries[b.id * 3], alignment: Alignment.center, child: Text(b.text, style: const TextStyle(fontSize: 28)))],
      ),
    );
  }
}
```

## Смешанное задание 20. Список сообщений чата с пагинацией

`lib/m20.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ChatScreen()));
class Message {
  final int id;
  final String text;
  Message(this.id, this.text);
}
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}
class _ChatScreenState extends State<ChatScreen> {
  final List<Message> _messages = [for (int i = 20; i >= 11; i--) Message(i, 'Сообщение номер $i')];
  int _oldest = 11;
  void _loadMore() {
    setState(() {
      for (int i = 0; i < 10 && _oldest > 1; i++) {
        _oldest--;
        _messages.add(Message(_oldest, 'Сообщение номер $_oldest'));
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Чат')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              reverse: true,
              children: [
                for (final m in _messages) Padding(key: ValueKey(m.id), padding: const EdgeInsets.all(8), child: SelectableText(m.text)),
                TextButton(onPressed: _loadMore, child: const Text('Загрузить ранее')),
              ],
            ),
          ),
          const Padding(padding: EdgeInsets.all(8), child: TextField(decoration: InputDecoration(hintText: 'Сообщение'))),
        ],
      ),
    );
  }
}
```

## Смешанное задание 21. Интерактивный туториал (Spotlight Onboarding)

`lib/m21.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SpotlightScreen()));
class SpotlightScreen extends StatefulWidget {
  const SpotlightScreen({super.key});
  @override
  State<SpotlightScreen> createState() => _SpotlightScreenState();
}
class _SpotlightScreenState extends State<SpotlightScreen> {
  final GlobalKey _buttonKey = GlobalKey();
  Rect? _hole;
  void _showTutorial() {
    final box = _buttonKey.currentContext!.findRenderObject() as RenderBox;
    final pos = box.localToGlobal(Offset.zero);
    setState(() => _hole = (pos & box.size).inflate(8));
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(title: const Text('Spotlight')),
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(key: _buttonKey, onPressed: () {}, child: const Text('Добавить в корзину')),
                TextButton(onPressed: _showTutorial, child: const Text('Показать подсказку')),
              ],
            ),
          ),
        ),
        if (_hole != null)
          Positioned.fill(
            child: GestureDetector(onTap: () => setState(() => _hole = null), child: CustomPaint(painter: _HolePainter(_hole!))),
          ),
      ],
    );
  }
}
class _HolePainter extends CustomPainter {
  final Rect hole;
  _HolePainter(this.hole);
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path.combine(
      PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      Path()..addRRect(RRect.fromRectAndRadius(hole, const Radius.circular(12))),
    );
    canvas.drawPath(path, Paint()..color = Colors.black87);
  }
  @override
  bool shouldRepaint(covariant _HolePainter old) => old.hole != hole;
}
```

## Смешанное задание 22. Валидация многостраничной анкеты

`lib/m22.dart`

```dart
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
```

## Смешанное задание 23. Программная прокрутка к полю с ошибкой

`lib/m23.dart`

```dart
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
```

## Смешанное задание 24. Контекстное меню над элементом по тапу

`lib/m24.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: MenuCardsScreen()));
class MenuCardsScreen extends StatefulWidget {
  const MenuCardsScreen({super.key});
  @override
  State<MenuCardsScreen> createState() => _MenuCardsScreenState();
}
class _MenuCardsScreenState extends State<MenuCardsScreen> {
  final List<GlobalKey> _keys = [for (int i = 0; i < 5; i++) GlobalKey()];
  Future<void> _openMenu(int i) async {
    final box = _keys[i].currentContext!.findRenderObject() as RenderBox;
    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final topLeft = box.localToGlobal(Offset(0, box.size.height), ancestor: overlay);
    final rect = RelativeRect.fromLTRB(topLeft.dx, topLeft.dy, overlay.size.width - topLeft.dx - box.size.width, 0);
    final result = await showMenu<String>(
      context: context,
      position: rect,
      items: const [PopupMenuItem(value: 'edit', child: Text('Изменить')), PopupMenuItem(value: 'delete', child: Text('Удалить'))],
    );
    if (result != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Карточка ${i + 1}: $result')));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Меню под карточкой')),
      body: ListView(
        children: [for (int i = 0; i < _keys.length; i++) Card(key: _keys[i], child: ListTile(title: Text('Карточка ${i + 1}'), onTap: () => _openMenu(i)))],
      ),
    );
  }
}
```

## Смешанное задание 25. Экспорт визитки в графический файл

`lib/m25.dart`

```dart
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
void main() => runApp(const MaterialApp(home: BusinessCardScreen()));
class BusinessCardScreen extends StatefulWidget {
  const BusinessCardScreen({super.key});
  @override
  State<BusinessCardScreen> createState() => _BusinessCardScreenState();
}
class _BusinessCardScreenState extends State<BusinessCardScreen> {
  final GlobalKey _cardKey = GlobalKey();
  String _status = '';
  Future<void> _export() async {
    final boundary = _cardKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('${Directory.systemTemp.path}${Platform.pathSeparator}business_card.png');
    await file.writeAsBytes(data!.buffer.asUint8List());
    setState(() => _status = 'Сохранено: ${file.path}');
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Экспорт визитки')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RepaintBoundary(
              key: _cardKey,
              child: Container(
                width: 300,
                padding: const EdgeInsets.all(16),
                color: Colors.indigo,
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Иван Петров', style: TextStyle(color: Colors.white, fontSize: 24)),
                    Text('Flutter-разработчик', style: TextStyle(color: Colors.white70)),
                    Text('ivan@example.com', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),
            ElevatedButton(onPressed: _export, child: const Text('Сохранить в PNG')),
            Padding(padding: const EdgeInsets.all(8), child: Text(_status)),
          ],
        ),
      ),
    );
  }
}
```

## Смешанное задание 26. Программное открытие бокового меню (ScaffoldState)

`lib/m26.dart`

```dart
import 'package:flutter/material.dart';
final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
class DrawerService {
  static void open() => scaffoldKey.currentState?.openDrawer();
  static void close() => scaffoldKey.currentState?.closeDrawer();
}
void main() => runApp(const MaterialApp(home: DrawerScreen()));
class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(title: const Text('Drawer из сервиса'), automaticallyImplyLeading: false),
      drawer: const Drawer(child: Center(child: Text('Боковое меню'))),
      body: Center(child: ElevatedButton(onPressed: DrawerService.open, child: const Text('Открыть через сервис'))),
    );
  }
}
```

## Смешанное задание 27. Анимация перелёта товара в корзину

`lib/m27.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FlyScreen()));
class FlyScreen extends StatefulWidget {
  const FlyScreen({super.key});
  @override
  State<FlyScreen> createState() => _FlyScreenState();
}
class _FlyScreenState extends State<FlyScreen> {
  final GlobalKey _cartKey = GlobalKey();
  final List<GlobalKey> _itemKeys = [for (int i = 0; i < 4; i++) GlobalKey()];
  int _count = 0;
  Offset _center(GlobalKey k) {
    final box = k.currentContext!.findRenderObject() as RenderBox;
    return box.localToGlobal(box.size.center(Offset.zero));
  }
  void _fly(int i) {
    final from = _center(_itemKeys[i]);
    final to = _center(_cartKey);
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
        onEnd: () {
          entry.remove();
          setState(() => _count++);
        },
        builder: (context, t, child) {
          final p = Offset.lerp(from, to, t)!;
          return Positioned(left: p.dx - 15, top: p.dy - 15, child: IgnorePointer(child: Opacity(opacity: 1 - t * 0.5, child: child)));
        },
        child: Container(width: 30, height: 30, decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle)),
      ),
    );
    Overlay.of(context).insert(entry);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Магазин'),
        actions: [Padding(padding: const EdgeInsets.all(16), child: Icon(Icons.shopping_cart, key: _cartKey)), Center(child: Text('$_count'))],
      ),
      body: ListView(
        children: [
          for (int i = 0; i < _itemKeys.length; i++)
            ListTile(
              leading: Icon(Icons.shopping_bag, key: _itemKeys[i]),
              title: Text('Товар ${i + 1}'),
              trailing: IconButton(icon: const Icon(Icons.add_shopping_cart), onPressed: () => _fly(i)),
            ),
        ],
      ),
    );
  }
}
```

## Смешанное задание 28. Доступ к контроллеру видеоплеера

`lib/m28.dart`

```dart
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PauseScreen()));
class VideoPlayer extends StatefulWidget {
  const VideoPlayer({super.key});
  @override
  State<VideoPlayer> createState() => VideoPlayerState();
}
class VideoPlayerState extends State<VideoPlayer> {
  int _seconds = 0;
  bool _playing = true;
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_playing) setState(() => _seconds++);
    });
  }
  void pause() => setState(() => _playing = false);
  void play() => setState(() => _playing = true);
  bool get isPlaying => _playing;
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Container(color: Colors.black, padding: const EdgeInsets.all(24), child: Text('${_playing ? 'Играет' : 'Пауза'}: $_seconds с', style: const TextStyle(color: Colors.white)));
  }
}
class PauseScreen extends StatelessWidget {
  const PauseScreen({super.key});
  static final GlobalKey<VideoPlayerState> _playerKey = GlobalKey<VideoPlayerState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Управление плеером')),
      body: Column(
        children: [
          VideoPlayer(key: _playerKey),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: () => _playerKey.currentState?.pause(), child: const Text('Пауза')),
              const SizedBox(width: 8),
              ElevatedButton(onPressed: () => _playerKey.currentState?.play(), child: const Text('Играть')),
            ],
          ),
        ],
      ),
    );
  }
}
```

## Смешанное задание 29. Динамический тултип с указателем

`lib/m29.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PointerTooltipScreen()));
class PointerTooltipScreen extends StatefulWidget {
  const PointerTooltipScreen({super.key});
  @override
  State<PointerTooltipScreen> createState() => _PointerTooltipScreenState();
}
class _PointerTooltipScreenState extends State<PointerTooltipScreen> {
  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _targetKey = GlobalKey();
  Rect? _target;
  void _toggle() {
    if (_target != null) {
      setState(() => _target = null);
      return;
    }
    final stackBox = _stackKey.currentContext!.findRenderObject() as RenderBox;
    final box = _targetKey.currentContext!.findRenderObject() as RenderBox;
    setState(() => _target = stackBox.globalToLocal(box.localToGlobal(Offset.zero)) & box.size);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        key: _stackKey,
        children: [
          Positioned(left: 60, top: 300, child: ElevatedButton(key: _targetKey, onPressed: _toggle, child: const Text('Цель'))),
          if (_target != null) ...[
            Positioned(left: 20, top: _target!.top - 90, width: 220, child: Container(padding: const EdgeInsets.all(12), color: Colors.black87, child: const Text('Подсказка', style: TextStyle(color: Colors.white)))),
            Positioned(left: _target!.center.dx - 12, top: _target!.top - 30, width: 24, height: 24, child: CustomPaint(painter: _TrianglePainter())),
          ],
        ],
      ),
    );
  }
}
class _TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = Colors.black87);
  }
  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
```

## Смешанное задание 30. Замер реальной высоты контента

`lib/m30.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: MeasureScreen()));
class ReviewCard extends StatelessWidget {
  final String text;
  const ReviewCard({super.key, required this.text});
  @override
  Widget build(BuildContext context) => Container(width: 300, padding: const EdgeInsets.all(12), color: Colors.amber.shade100, child: Text(text));
}
class MeasureScreen extends StatefulWidget {
  const MeasureScreen({super.key});
  @override
  State<MeasureScreen> createState() => _MeasureScreenState();
}
class _MeasureScreenState extends State<MeasureScreen> {
  final GlobalKey _reviewKey = GlobalKey();
  final String _text = 'Очень длинный отзыв о товаре. ' * 12;
  double? _height;
  bool _show = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final box = _reviewKey.currentContext!.findRenderObject() as RenderBox;
      setState(() => _height = box.size.height);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_height == null ? 'Измерение...' : 'Высота отзыва: ${_height!.toStringAsFixed(1)}')),
      body: Column(
        children: [
          Offstage(child: ReviewCard(key: _reviewKey, text: _text)),
          ElevatedButton(onPressed: () => setState(() => _show = true), child: const Text('Показать отзыв')),
          if (_show) ReviewCard(text: _text),
        ],
      ),
    );
  }
}
```

## Смешанное задание 31. Плавающее видео «Картинка в картинке»

`lib/m31.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PipScreen()));
class Player extends StatefulWidget {
  final bool mini;
  const Player({super.key, required this.mini});
  @override
  State<Player> createState() => _PlayerState();
}
class _PlayerState extends State<Player> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.mini ? 140 : double.infinity,
      height: widget.mini ? 80 : 220,
      color: Colors.black,
      child: AnimatedBuilder(animation: _c, builder: (context, child) => Center(child: Text('Звук идёт ${(_c.value * 4).toStringAsFixed(1)}', style: const TextStyle(color: Colors.white)))),
    );
  }
}
class PipScreen extends StatefulWidget {
  const PipScreen({super.key});
  @override
  State<PipScreen> createState() => _PipScreenState();
}
class _PipScreenState extends State<PipScreen> {
  final GlobalKey _playerKey = GlobalKey();
  final ScrollController _scroll = ScrollController();
  bool _mini = false;
  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final mini = _scroll.offset > 220;
      if (mini != _mini) setState(() => _mini = mini);
    });
  }
  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final player = Player(key: _playerKey, mini: _mini);
    return Scaffold(
      appBar: AppBar(title: const Text('Картинка в картинке')),
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scroll,
            child: Column(
              children: [
                _mini ? const SizedBox(height: 220) : player,
                for (int i = 0; i < 40; i++) ListTile(title: Text('Строка $i')),
              ],
            ),
          ),
          if (_mini) Positioned(right: 12, bottom: 12, child: player),
        ],
      ),
    );
  }
}
```

## Смешанное задание 32. Смена ориентации с перестройкой дерева

`lib/m32.dart`

```dart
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
```

## Смешанное задание 33. Анимация героя (Hero Animation)

`lib/m33.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CatalogScreen()));
class Book {
  final int id;
  final String title;
  const Book(this.id, this.title);
}
const List<Book> books = [Book(1, 'Война и мир'), Book(2, 'Идиот'), Book(3, 'Мастер и Маргарита'), Book(4, 'Евгений Онегин')];
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Книги')),
      body: GridView.count(
        crossAxisCount: 2,
        children: [
          for (final b in books)
            GestureDetector(
              key: ValueKey('book_${b.id}'),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(book: b))),
              child: Hero(tag: ValueKey('cover_${b.id}'), child: Cover(book: b)),
            ),
        ],
      ),
    );
  }
}
class Cover extends StatelessWidget {
  final Book book;
  const Cover({super.key, required this.book});
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.primaries[book.id * 3],
      child: Center(child: Text(book.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18))),
    );
  }
}
class DetailScreen extends StatelessWidget {
  final Book book;
  const DetailScreen({super.key, required this.book});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: Center(child: SizedBox(width: 250, height: 350, child: Hero(tag: ValueKey('cover_${book.id}'), child: Cover(book: book)))),
    );
  }
}
```

## Смешанное задание 34. Переключение между режимами таблицы и списка

`lib/m34.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ListGridSwitch()));
class LoadedImage extends StatefulWidget {
  final int id;
  const LoadedImage({super.key, required this.id});
  @override
  State<LoadedImage> createState() => _LoadedImageState();
}
class _LoadedImageState extends State<LoadedImage> {
  bool _loaded = false;
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _loaded = true);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      height: 100,
      margin: const EdgeInsets.all(6),
      alignment: Alignment.center,
      color: _loaded ? Colors.green.shade200 : Colors.grey.shade300,
      child: _loaded ? Text('Картинка ${widget.id}') : const CircularProgressIndicator(),
    );
  }
}
class ListGridSwitch extends StatefulWidget {
  const ListGridSwitch({super.key});
  @override
  State<ListGridSwitch> createState() => _ListGridSwitchState();
}
class _ListGridSwitchState extends State<ListGridSwitch> {
  final List<GlobalKey> _keys = [for (int i = 0; i < 6; i++) GlobalKey()];
  bool _grid = false;
  @override
  Widget build(BuildContext context) {
    final items = [for (int i = 0; i < _keys.length; i++) LoadedImage(key: _keys[i], id: i + 1)];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Список / сетка'),
        actions: [IconButton(icon: Icon(_grid ? Icons.list : Icons.grid_view), onPressed: () => setState(() => _grid = !_grid))],
      ),
      body: SingleChildScrollView(child: _grid ? Wrap(children: items) : Column(children: items)),
    );
  }
}
```

## Смешанное задание 35. Сброс формы по таймауту

`lib/m35.dart`

```dart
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
```

## Смешанное задание 36. Перемещение текстового редактора

`lib/m36.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CommentsScreen()));
class Editor extends StatefulWidget {
  const Editor({super.key});
  @override
  State<Editor> createState() => _EditorState();
}
class _EditorState extends State<Editor> {
  final TextEditingController _controller = TextEditingController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(8), child: TextField(controller: _controller, decoration: const InputDecoration(hintText: 'Ваш комментарий', border: OutlineInputBorder())));
  }
}
class CommentsScreen extends StatefulWidget {
  const CommentsScreen({super.key});
  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}
class _CommentsScreenState extends State<CommentsScreen> {
  final GlobalKey _editorKey = GlobalKey();
  bool _pinned = false;
  @override
  Widget build(BuildContext context) {
    final editor = Editor(key: _editorKey);
    return Scaffold(
      appBar: AppBar(title: const Text('Комментарии'), actions: [IconButton(icon: Icon(_pinned ? Icons.push_pin : Icons.push_pin_outlined), onPressed: () => setState(() => _pinned = !_pinned))]),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(children: [if (!_pinned) editor, for (int i = 1; i <= 15; i++) ListTile(title: Text('Комментарий $i'))]),
            ),
          ),
          if (_pinned) editor,
        ],
      ),
    );
  }
}
```

## Смешанное задание 37. Интерактивная игра «Пятнашки»

`lib/m37.dart`

```dart
import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FifteenPuzzle()));
class FifteenPuzzle extends StatefulWidget {
  const FifteenPuzzle({super.key});
  @override
  State<FifteenPuzzle> createState() => _FifteenPuzzleState();
}
class _FifteenPuzzleState extends State<FifteenPuzzle> {
  late List<int> _cells;
  @override
  void initState() {
    super.initState();
    _shuffle();
  }
  void _shuffle() {
    _cells = [for (int i = 1; i < 16; i++) i, 0];
    final r = Random();
    for (int k = 0; k < 200; k++) {
      final z = _cells.indexOf(0);
      final options = _neighbors(z);
      final t = options[r.nextInt(options.length)];
      _cells[z] = _cells[t];
      _cells[t] = 0;
    }
  }
  List<int> _neighbors(int i) {
    final row = i ~/ 4;
    final col = i % 4;
    return [if (row > 0) i - 4, if (row < 3) i + 4, if (col > 0) i - 1, if (col < 3) i + 1];
  }
  bool get _won {
    for (int i = 0; i < 15; i++) {
      if (_cells[i] != i + 1) return false;
    }
    return true;
  }
  void _tap(int value) {
    final i = _cells.indexOf(value);
    final z = _cells.indexOf(0);
    if (_neighbors(i).contains(z)) {
      setState(() {
        _cells[z] = value;
        _cells[i] = 0;
      });
      if (_won) {
        showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Победа!'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))]));
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    const double size = 80;
    return Scaffold(
      appBar: AppBar(title: Text(_won ? 'Победа!' : 'Пятнашки'), actions: [IconButton(icon: const Icon(Icons.shuffle), onPressed: () => setState(_shuffle))]),
      body: Center(
        child: SizedBox(
          width: size * 4,
          height: size * 4,
          child: Stack(
            children: [
              for (int v = 1; v < 16; v++)
                AnimatedPositioned(
                  key: ValueKey(v),
                  duration: const Duration(milliseconds: 200),
                  left: (_cells.indexOf(v) % 4) * size,
                  top: (_cells.indexOf(v) ~/ 4) * size,
                  width: size,
                  height: size,
                  child: GestureDetector(
                    onTap: () => _tap(v),
                    child: Container(margin: const EdgeInsets.all(2), alignment: Alignment.center, color: Colors.teal, child: Text('$v', style: const TextStyle(fontSize: 24, color: Colors.white))),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
```

## Смешанное задание 38. Перезапуск анимации салюта

`lib/m38.dart`

```dart
import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FireworksScreen()));
class Fireworks extends StatefulWidget {
  const Fireworks({super.key});
  @override
  State<Fireworks> createState() => _FireworksState();
}
class _FireworksState extends State<Fireworks> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 2))..forward();
  final Random _r = Random();
  late final List<double> _angles = [for (int i = 0; i < 40; i++) _r.nextDouble() * 2 * pi];
  late final List<double> _speeds = [for (int i = 0; i < 40; i++) 60 + _r.nextDouble() * 120];
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) => CustomPaint(size: Size.infinite, painter: _SparksPainter(_c.value, _angles, _speeds)),
    );
  }
}
class _SparksPainter extends CustomPainter {
  final double t;
  final List<double> angles;
  final List<double> speeds;
  _SparksPainter(this.t, this.angles, this.speeds);
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    for (int i = 0; i < angles.length; i++) {
      final p = c + Offset(cos(angles[i]), sin(angles[i])) * speeds[i] * t * 2;
      canvas.drawCircle(p, 4 * (1 - t), Paint()..color = Colors.primaries[i % Colors.primaries.length].withOpacity(1 - t));
    }
  }
  @override
  bool shouldRepaint(covariant _SparksPainter old) => old.t != t;
}
class FireworksScreen extends StatefulWidget {
  const FireworksScreen({super.key});
  @override
  State<FireworksScreen> createState() => _FireworksScreenState();
}
class _FireworksScreenState extends State<FireworksScreen> {
  Key _key = UniqueKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Салют по тапу')),
      body: GestureDetector(behavior: HitTestBehavior.opaque, onTap: () => setState(() => _key = UniqueKey()), child: Fireworks(key: _key)),
    );
  }
}
```

## Смешанное задание 39. Кастомный слайдер сравнения двух экранов

`lib/m39.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CompareSlider()));
class CounterPanel extends StatefulWidget {
  final String title;
  final Color color;
  const CounterPanel({super.key, required this.title, required this.color});
  @override
  State<CounterPanel> createState() => _CounterPanelState();
}
class _CounterPanelState extends State<CounterPanel> {
  int _n = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.color,
      alignment: Alignment.center,
      child: ElevatedButton(onPressed: () => setState(() => _n++), child: Text('${widget.title}: $_n')),
    );
  }
}
class CompareSlider extends StatefulWidget {
  const CompareSlider({super.key});
  @override
  State<CompareSlider> createState() => _CompareSliderState();
}
class _CompareSliderState extends State<CompareSlider> {
  final GlobalKey _leftKey = GlobalKey();
  final GlobalKey _rightKey = GlobalKey();
  double _split = 0.5;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Сравнение экранов')),
      body: LayoutBuilder(
        builder: (context, box) => GestureDetector(
          onHorizontalDragUpdate: (d) => setState(() => _split = (_split + d.delta.dx / box.maxWidth).clamp(0.1, 0.9)),
          child: Stack(
            children: [
              Positioned.fill(child: CounterPanel(key: _rightKey, title: 'Справа', color: Colors.lightBlue.shade100)),
              Positioned.fill(
                child: ClipRect(clipper: _SplitClipper(_split), child: CounterPanel(key: _leftKey, title: 'Слева', color: Colors.orange.shade100)),
              ),
              Positioned(left: box.maxWidth * _split - 2, top: 0, bottom: 0, width: 4, child: const ColoredBox(color: Colors.black)),
            ],
          ),
        ),
      ),
    );
  }
}
class _SplitClipper extends CustomClipper<Rect> {
  final double split;
  _SplitClipper(this.split);
  @override
  Rect getClip(Size size) => Rect.fromLTWH(0, 0, size.width * split, size.height);
  @override
  bool shouldReclip(covariant _SplitClipper old) => old.split != split;
}
```

## Смешанное задание 40. Перенос виджета между вкладками таббара

`lib/m40.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: DraftTabs()));
class DraftEditor extends StatefulWidget {
  const DraftEditor({super.key});
  @override
  State<DraftEditor> createState() => _DraftEditorState();
}
class _DraftEditorState extends State<DraftEditor> {
  final TextEditingController _controller = TextEditingController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(8), child: TextField(controller: _controller, maxLines: 4, decoration: const InputDecoration(hintText: 'Черновик письма', border: OutlineInputBorder())));
  }
}
class DraftTabs extends StatefulWidget {
  const DraftTabs({super.key});
  @override
  State<DraftTabs> createState() => _DraftTabsState();
}
class _DraftTabsState extends State<DraftTabs> with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 2, vsync: this)..addListener(() => setState(() {}));
  final GlobalKey _draftKey = GlobalKey();
  int _owner = 0;
  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final draft = DraftEditor(key: _draftKey);
    return Scaffold(
      appBar: AppBar(title: const Text('Черновик'), bottom: TabBar(controller: _tabs, tabs: const [Tab(text: 'Первая'), Tab(text: 'Вторая')])),
      body: IndexedStack(
        index: _tabs.index,
        children: [
          Column(children: [if (_owner == 0) draft, ElevatedButton(onPressed: () => setState(() => _owner = 1), child: const Text('Во вторую вкладку'))]),
          Column(children: [if (_owner == 1) draft, ElevatedButton(onPressed: () => setState(() => _owner = 0), child: const Text('В первую вкладку'))]),
        ],
      ),
    );
  }
}
```

## Смешанное задание 41. Сохранение скролла в 4 вкладках BottomNavigationBar

`lib/m41.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FourTabsScreen()));
class FourTabsScreen extends StatefulWidget {
  const FourTabsScreen({super.key});
  @override
  State<FourTabsScreen> createState() => _FourTabsScreenState();
}
class _FourTabsScreenState extends State<FourTabsScreen> {
  static const List<String> _titles = ['Главная', 'Поиск', 'Уведомления', 'Профиль'];
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      for (final t in _titles)
        ListView.builder(key: PageStorageKey<String>('feed_$t'), itemCount: 100, itemBuilder: (context, i) => ListTile(title: Text('$t: запись $i'))),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          for (final t in _titles) BottomNavigationBarItem(icon: const Icon(Icons.circle), label: t),
        ],
      ),
    );
  }
}
```

## Смешанное задание 42. Вложенные горизонтальные карусели

`lib/m42.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CinemaScreen()));
class CinemaScreen extends StatelessWidget {
  const CinemaScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Онлайн-кинотеатр')),
      body: ListView.builder(
        key: const PageStorageKey<String>('cinema_vertical'),
        itemCount: 10,
        itemBuilder: (context, row) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: const EdgeInsets.all(8), child: Text('Подборка ${row + 1}', style: const TextStyle(fontSize: 18))),
            SizedBox(
              height: 140,
              child: ListView.builder(
                key: PageStorageKey<String>('cinema_row_$row'),
                scrollDirection: Axis.horizontal,
                itemCount: 30,
                itemBuilder: (context, i) => Container(width: 100, margin: const EdgeInsets.all(6), color: Colors.primaries[(row + i) % Colors.primaries.length], alignment: Alignment.center, child: Text('Фильм $i')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Смешанное задание 43. Очистка сохранённого скролла при логауте

`lib/m43.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: LogoutScreen()));
class LogoutScreen extends StatefulWidget {
  const LogoutScreen({super.key});
  @override
  State<LogoutScreen> createState() => _LogoutScreenState();
}
class _LogoutScreenState extends State<LogoutScreen> {
  PageStorageBucket _bucket = PageStorageBucket();
  Key _sessionKey = UniqueKey();
  int _tab = 0;
  void _logout() {
    setState(() {
      _bucket = PageStorageBucket();
      _sessionKey = UniqueKey();
      _tab = 0;
    });
  }
  @override
  Widget build(BuildContext context) {
    return PageStorage(
      bucket: _bucket,
      child: Scaffold(
        appBar: AppBar(title: const Text('Профиль'), actions: [IconButton(icon: const Icon(Icons.logout), onPressed: _logout)]),
        body: KeyedSubtree(
          key: _sessionKey,
          child: _tab == 0
              ? ListView.builder(key: const PageStorageKey<String>('tab_a'), itemCount: 100, itemBuilder: (context, i) => ListTile(title: Text('Лента A: $i')))
              : ListView.builder(key: const PageStorageKey<String>('tab_b'), itemCount: 100, itemBuilder: (context, i) => ListTile(title: Text('Лента B: $i'))),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _tab,
          onTap: (i) => setState(() => _tab = i),
          items: const [BottomNavigationBarItem(icon: Icon(Icons.list), label: 'A'), BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'B')],
        ),
      ),
    );
  }
}
```

## Смешанное задание 44. Сохранение раскрытых категорий каталога

`lib/m44.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ExpansionScreen()));
class ExpansionScreen extends StatefulWidget {
  const ExpansionScreen({super.key});
  @override
  State<ExpansionScreen> createState() => _ExpansionScreenState();
}
class _ExpansionScreenState extends State<ExpansionScreen> {
  int _tab = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Категории')),
      body: _tab == 0
          ? ListView(
              children: [
                for (int i = 1; i <= 5; i++)
                  ExpansionTile(
                    key: PageStorageKey<String>('category_$i'),
                    title: Text('Категория $i'),
                    children: [for (int j = 1; j <= 3; j++) ListTile(title: Text('Товар $i.$j'))],
                  ),
              ],
            )
          : const Center(child: Text('Другой экран')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        items: const [BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Каталог'), BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Инфо')],
      ),
    );
  }
}
```

## Смешанное задание 45. Кэш введённых фильтров в модальном окне

`lib/m45.dart`

```dart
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
```

## Смешанное задание 46. Оптимизация: GlobalKey против ValueKey

`lib/m46.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: KeyBenchmark()));
class Cell extends StatefulWidget {
  final int index;
  const Cell({super.key, required this.index});
  @override
  State<Cell> createState() => _CellState();
}
class _CellState extends State<Cell> {
  @override
  Widget build(BuildContext context) => ListTile(dense: true, title: Text('Элемент ${widget.index}'));
}
class KeyBenchmark extends StatefulWidget {
  const KeyBenchmark({super.key});
  @override
  State<KeyBenchmark> createState() => _KeyBenchmarkState();
}
class _KeyBenchmarkState extends State<KeyBenchmark> {
  static const int _count = 1000;
  final List<GlobalKey> _globalKeys = [for (int i = 0; i < _count; i++) GlobalKey()];
  bool _useGlobal = false;
  String _result = 'Нажмите «Замер»';
  int _tick = 0;
  void _measure() {
    final sw = Stopwatch()..start();
    setState(() => _tick++);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sw.stop();
      setState(() => _result = '${_useGlobal ? 'GlobalKey' : 'ValueKey'}: ${sw.elapsedMicroseconds / 1000} мс (замер №$_tick)');
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GlobalKey против ValueKey')),
      body: Column(
        children: [
          SwitchListTile(title: const Text('Использовать GlobalKey'), value: _useGlobal, onChanged: (v) => setState(() => _useGlobal = v)),
          ElevatedButton(onPressed: _measure, child: const Text('Замер')),
          Text(_result),
          Expanded(
            child: ListView(children: [for (int i = 0; i < _count; i++) Cell(key: _useGlobal ? _globalKeys[i] : ValueKey(i), index: i)]),
          ),
        ],
      ),
    );
  }
}
```

## Смешанное задание 47. Служебный KeyedSubtree для внешнего виджета

`lib/m47.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: WebTabsScreen()));
class ExternalWebView extends StatefulWidget {
  final String url;
  const ExternalWebView(this.url);
  @override
  State<ExternalWebView> createState() => _ExternalWebViewState();
}
class _ExternalWebViewState extends State<ExternalWebView> {
  int _scrolls = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _scrolls++),
      child: Container(color: Colors.blueGrey.shade100, alignment: Alignment.center, child: Text('${widget.url}\nНажатий внутри страницы: $_scrolls', textAlign: TextAlign.center)),
    );
  }
}
class WebTabsScreen extends StatefulWidget {
  const WebTabsScreen({super.key});
  @override
  State<WebTabsScreen> createState() => _WebTabsScreenState();
}
class _WebTabsScreenState extends State<WebTabsScreen> {
  final List<String> _urls = ['https://flutter.dev', 'https://dart.dev'];
  int _selected = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вкладки браузера'),
        actions: [IconButton(icon: const Icon(Icons.swap_horiz), onPressed: () => setState(() => _urls.insert(0, _urls.removeLast())))],
      ),
      body: Column(
        children: [
          Row(
            children: [
              for (int i = 0; i < _urls.length; i++)
                Expanded(child: TextButton(key: ValueKey('tab_${_urls[i]}'), onPressed: () => setState(() => _selected = i), child: Text(_urls[i]))),
            ],
          ),
          Expanded(
            child: Stack(
              children: [
                for (int i = 0; i < _urls.length; i++)
                  KeyedSubtree(
                    key: ValueKey(_urls[i]),
                    child: Offstage(offstage: i != _selected, child: ExternalWebView(_urls[i])),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

## Смешанное задание 48. Динамический генератор ключей сущностей (KeyFactory)

`lib/m48.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: KeyFactoryScreen()));
class EntityKey<T> extends ValueKey<String> {
  const EntityKey(super.value);
  @override
  bool operator ==(Object other) => other is EntityKey<T> && other.value == value;
  @override
  int get hashCode => Object.hash(T, value);
}
class KeyFactory {
  static EntityKey<T> entity<T>(Object id) => EntityKey<T>('$T:$id');
  static EntityKey<T> composite<T>(List<Object> ids) => EntityKey<T>('$T:${ids.join(':')}');
  static ValueKey<String> screen(String name) => ValueKey<String>('screen:$name');
  static ValueKey<String> button(String name) => ValueKey<String>('btn:$name');
}
class User {}
class Order {}
class KeyFactoryScreen extends StatelessWidget {
  const KeyFactoryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final keys = [KeyFactory.entity<User>(42), KeyFactory.entity<Order>(42), KeyFactory.composite<Order>([42, 'item', 7]), KeyFactory.screen('home'), KeyFactory.button('checkout')];
    return Scaffold(
      appBar: AppBar(title: const Text('KeyFactory')),
      body: ListView(
        children: [
          for (final k in keys) ListTile(key: k, title: Text(k.toString())),
          ListTile(title: Text('User:42 == Order:42 → ${KeyFactory.entity<User>(42) == KeyFactory.entity<Order>(42)}')),
          ListTile(title: Text('User:42 == User:42 → ${KeyFactory.entity<User>(42) == KeyFactory.entity<User>(42)}')),
        ],
      ),
    );
  }
}
```

## Смешанное задание 49. Тестирование виджетов с использованием Keys

`lib/m49.dart`

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CheckoutScreen()));
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}
class _CheckoutScreenState extends State<CheckoutScreen> {
  String _status = 'Корзина';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Оформление')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_status, key: const ValueKey('status_text')),
            ElevatedButton(key: const ValueKey('btn_checkout'), onPressed: () => setState(() => _status = 'Заказ оформлен'), child: const Text('Оформить заказ')),
          ],
        ),
      ),
    );
  }
}
```

`test/m49_test.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keys_mastery/m49.dart';
void main() {
  testWidgets('кнопка оформления находится по ключу', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CheckoutScreen()));
    expect(find.byKey(const ValueKey('btn_checkout')), findsOneWidget);
    expect(find.text('Корзина'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('btn_checkout')));
    await tester.pump();
    expect(find.byKey(const ValueKey('status_text')), findsOneWidget);
    expect(find.text('Заказ оформлен'), findsOneWidget);
  });
}
```

## Смешанное задание 50. Итоговый конструктор дашборда

`lib/m50.dart`

```dart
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
```
