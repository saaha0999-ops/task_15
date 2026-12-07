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
