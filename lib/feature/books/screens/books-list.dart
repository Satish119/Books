import 'package:books/feature/books/bloc/books-bloc.dart';
import 'package:books/feature/books/models/book.dart';
import 'package:books/feature/books/screens/book-item-card.dart';
import 'package:books/utils/shimmer-widget.dart';
import 'package:flutter/material.dart';

class BooksList extends StatefulWidget {
  const BooksList({super.key});

  @override
  State<BooksList> createState() => _BooksListState();
}

class _BooksListState extends State<BooksList> {
  @override
  void initState() {
    super.initState();
    getBooksData();
  }

  getBooksData() {
    booksBloc.getBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Books List'),
        ),
        body: RefreshIndicator(
            onRefresh: onRefresh,
            child: StreamBuilder<List<ReadingLogEntries>>(
                stream: booksBloc.responseData,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    List<ReadingLogEntries> books = snapshot.data ?? [];
                    return ListView.builder(
                        itemCount: books.length,
                        itemBuilder: (context, index) => BookCard(
                              book: books[index],
                            ));
                  } else if (snapshot.hasError) {
                    return ErrorWidget('Error: ${snapshot.error}');
                  } else {
                    return const ListShimmerWidget();
                  }
                })));
  }

  Future<void> onRefresh() async {
    getBooksData();
  }
}
