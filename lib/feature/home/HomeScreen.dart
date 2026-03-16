import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_cubit/home_cubit.dart';
class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("Books App"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            context.read<HomeCubit>().getBooks();
          }, icon: Icon(Icons.refresh))
        ],
      ),
      body: BlocConsumer<HomeCubit, HomeState>(
    listener: (context, state) {
      if (state is ErrorState) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("ERROR: ${state.message}")),
        );
      }
    },
    builder: (context, state) {
      if (state is BooksLoading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (state is BooksLoaded) {
        return ListView.builder(
          itemCount: state.books.length,
          itemBuilder: (context, index) {
            final book = state.books[index];
            return ListTile(
              title: Text(book.title),
              subtitle: Text(book.authors?.join(', ') ?? 'Unknown'),
            );
          },
        );
      }
      return const Center(child: Text("Press refresh to load books"));
    },
    ),
    );
  }
}
