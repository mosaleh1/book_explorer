
import 'package:book_store/core/remote/BooksDioClientImpl.dart';
import 'package:book_store/core/singltons/DioBooksInstance.dart';
import 'package:book_store/feature/home/HomeScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/repository/BooksRepo.dart';
import 'feature/home/home_cubit/home_cubit.dart';

Future<void> main() async {
  final booksClient = DioBooksClientImplementation(DioBooksSingleton.getInstance());
  final booksRepo = BooksRepo(booksClient);

  await dotenv.load(fileName: ".env");
  runApp(BlocProvider(
    create: (context) => HomeCubit(booksRepo),
    child: const BooksApp(),
  ));
}

class BooksApp extends StatelessWidget {
  const BooksApp({super.key});



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Books App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Homescreen(),
    );
  }
}