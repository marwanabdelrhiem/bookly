import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/model/book/book.dart';
import '../../../manager/all_books_cubit/all_books_cubit.dart';
import '../../../manager/all_books_cubit/all_books_state.dart';
import 'book_item.dart';

class BookItemListView extends StatelessWidget {
  const BookItemListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllBooksCubit, AllBooksState>(
      builder: (context, state) {
        if (state is AllBooksSuccess) {
          return SizedBox(
            height: 224,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.books.length,
              itemBuilder: (context, index) {
                return BookItem(
                  image: state.books[index]
                      .volumeInfo
                      ?.imageLinks
                      ?.thumbnail ??
                      "",
                );
              },
            ),
          );
        } else if (state is AllBooksError) {
          return Center(
            child: Text("${state.error}"),
          );
        }
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }
}