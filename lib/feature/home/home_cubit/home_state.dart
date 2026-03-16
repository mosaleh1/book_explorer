part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class BooksLoading extends HomeState {}

final class ErrorState extends HomeState {
  final String message;

  ErrorState(this.message);
}


final class BooksLoaded extends HomeState {
  final List<Book> books;

  BooksLoaded(this.books);
}
