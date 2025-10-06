import 'package:books/feature/books/service/api-provider.dart';

class Repository {
  final ApiProvider _apiProvider = ApiProvider();
  getBooks() async{
    return _apiProvider.getBooksList();
  }
}