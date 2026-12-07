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
