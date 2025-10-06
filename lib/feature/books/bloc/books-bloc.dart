import 'package:books/feature/books/models/book.dart';
import 'package:books/feature/books/service/repository.dart';
import 'package:rxdart/subjects.dart';

class BooksBloc {
  var repository = Repository();
  var serviceFetcher = PublishSubject<List<ReadingLogEntries>>();
  Stream<List<ReadingLogEntries>> get responseData => serviceFetcher.stream;

  getBooks() async {
    try {
      var response = await repository.getBooks();
      if (response != null) {
        List<ReadingLogEntries> books = (response.data['reading_log_entries'] as List)
            .map((e) => ReadingLogEntries.fromJson(e))
            .toList();

        serviceFetcher.sink.add(books);
      }
    } catch (e) {
      serviceFetcher.sink.addError(e);
    }
  }
}

final booksBloc = BooksBloc();
