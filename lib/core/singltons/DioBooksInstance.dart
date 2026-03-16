import 'package:dio/dio.dart';

class DioBooksSingleton {
  static final DioBooksSingleton _instance = DioBooksSingleton._internal();

  late Dio dio;

  // constructor خاص (private)
  DioBooksSingleton._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: "https://www.googleapis.com/books/v1",
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      ),
    );
    dio.interceptors.add(LogInterceptor(responseBody: true));
  }

  // getter للوصول للinstance
  static Dio getInstance() {
    return _instance.dio;
  }
}
