import 'package:bookly/core/network/api_service.dart';
import 'package:bookly/festures/home/data/repo/home_repo.dart';
import 'package:bookly/festures/home/data/repo/home_repo_impl.dart';
import 'package:bookly/festures/home/ui/manager/all_books_cubit/all_books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllBooksCubit extends Cubit<AllBooksState>{
  final HomeRepo homeRepo ;

  AllBooksCubit(this.homeRepo):super(AllBooksInitial());

  getAllBooks()async{
    var data = await homeRepo.fetchAllBooks();
    data.fold((error){
      emit(AllBooksError(error));
    }, (books){
      emit(AllBooksSuccess(books));
    });
  }
}