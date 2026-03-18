import '../models/Book.dart';

abstract class BooksClient {
  Future<List<Book>> getBooks(String searchQuery);
}
