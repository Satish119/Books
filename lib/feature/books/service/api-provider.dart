import 'package:books/feature/books/service/api-manager.dart';
import 'package:books/feature/books/service/urls.dart';
import 'package:dio/dio.dart';

class ApiProvider {
  getBooksList() async {
    Dio dio = await ApiManager.getDio();
    await dio.get(Urls.booksList).then((response) {
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception('Failed to load books');
      }
    }).catchError((error) {
      throw Exception('Failed to load books: $error');
    });
  }
}
