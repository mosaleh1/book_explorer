import 'package:book_store/core/remote/BooksClient.dart';

import '../models/Book.dart';

class BooksRepo {
  final BooksClient booksClient;
  BooksRepo(this.booksClient);

  Future<List<Book>> getBooks(String searchQuery) async {
    final books = await booksClient.getBooks(searchQuery);
    return books;
  }
}