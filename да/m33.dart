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
