import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bookly/festures/home/ui/manager/all_books_cubit/all_books_cubit.dart';
import 'package:bookly/festures/home/ui/manager/all_books_cubit/all_books_state.dart';
import 'book_item_list_view.dart';

class FeaturedBooksSection extends StatelessWidget {
  const FeaturedBooksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllBooksCubit, AllBooksState>(
      builder: (context, state) {
        if (state is AllBooksSuccess) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: BookItemListView(),
            ),
          );
        } else if (state is AllBooksError) {
          return SliverToBoxAdapter(
            child: Center(
              child: Text("Error: ${state.error}"),
            ),
          );
        } else {
          return const SliverToBoxAdapter(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      },
    );
  }
}