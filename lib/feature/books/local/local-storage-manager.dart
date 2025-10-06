import 'package:books/feature/books/models/book.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

class LocalStorageManager {
  static Box? _box;

  static init() async {
    final appDocumentDirectory = await getApplicationDocumentsDirectory();
    Hive.init(appDocumentDirectory.path);
    _box ??= await Hive.openBox(LocalStorageKeys.booksBox);
  }

  static saveBookDetails(Book book) {
    _box?.put('${LocalStorageKeys.bookDetails}-${book.id}', book);
  }

  static readBookDetails(int bookId) {
    return _box?.get('${LocalStorageKeys.bookDetails}-$bookId');
  }
}

class LocalStorageKeys {
  static const String booksBox = "books-box";
  static const String bookDetails = "book-details";
}
