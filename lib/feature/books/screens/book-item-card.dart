import 'package:books/feature/books/models/book.dart';
import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  final ReadingLogEntries book;
  const BookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(book.work?.title ?? 'No Title'),
      subtitle: Text(book.work?.authorNames?.join(', ') ?? 'Unknown Author'),
      leading: const Icon(Icons.keyboard_arrow_right_rounded),
    );
  }
}
