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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5D4037),
          primary: const Color(0xFF5D4037),
          secondary: const Color(0xFFD4AF37),
          surface: const Color(0xFFF5F5F5),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5F5F5),
          elevation: 0,
        ),
      ),
      home: const Homescreen(),
    );
  }
}