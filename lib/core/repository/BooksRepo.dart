import 'package:book_store/core/remote/BooksClient.dart';

import '../models/Book.dart';

class BooksRepo {
  final BooksClient booksClient;
  BooksRepo(this.booksClient);

  Future<List<Book>> getBooks() async {
    final books = await booksClient.getBooks();
    return books;
  }
}