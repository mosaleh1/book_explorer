import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/Book.dart';
import 'BooksClient.dart';

class DioBooksClientImplementation implements BooksClient {
  final Dio dio;

  DioBooksClientImplementation(this.dio);

  @override
  Future<List<Book>> getBooks() async {
    final key = dotenv.env['GOOGLE_API_KEY'];
    // get method
    final response = await dio.get(
      "/volumes",
      queryParameters: {
        "q": "subject:fiction",
        "orderBy": "newest",
        "maxResults": 10,
        "printType": "books",
        "key": key,
      },
    );
    final books = response.data['items']
        .map<Book>((item) => Book.fromJson(item))
        .toList();
    return books;
  }
}
