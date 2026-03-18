import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../core/models/Book.dart';
import '../../../core/repository/BooksRepo.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final BooksRepo repo;
  HomeCubit(this.repo) : super(HomeInitial());

  void getBooks(String searchQuery) async {
    emit(BooksLoading());
    try {
      final books = await repo.getBooks(searchQuery);
      emit(BooksLoaded(books));
    } catch (e) {
      emit(ErrorState(e.toString()));
    }
  }

  void clearBooks(){
    emit(BooksLoaded([]));
  }
}
