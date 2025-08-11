import 'package:bookly/core/network/api_service.dart';
import 'package:bookly/festures/home/data/repo/home_repo.dart';
import 'package:bookly/festures/home/data/repo/home_repo_impl.dart';
import 'package:bookly/festures/home/ui/manager/all_books_cubit/all_books_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/model/book/book.dart';
import 'best_seller_state.dart';

class BestSellerCubit extends Cubit<BestSellerState> {
  final HomeRepo homeRepo;

  BestSellerCubit(this.homeRepo) : super(BestSellerInitial());

  Future<void> getBestSellerBooks() async {
    Either<String, List<Book>> result = await homeRepo.fetchBestSellerBooks();

    result.fold(
          (String error) {
        emit(BestSellerFailure(error));
      },
          (List<Book> books) {
        emit(BestSellerSuccess(books));
      },
    );
  }
}
