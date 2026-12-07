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
