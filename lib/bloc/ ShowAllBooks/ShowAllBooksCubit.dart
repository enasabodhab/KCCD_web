import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/ShowAllBooksModel.dart';
import 'ShowAllBooksState.dart';

class ShowAllBooksCubit extends Cubit<ShowAllBooksState> {
  ShowAllBooksCubit() : super(const ShowAllBooksInitialState());

  static ShowAllBooksCubit get(context) => BlocProvider.of(context);

  ShowAllBooksModel? showAllBooksModel;
  List<BookData>? allBooks;

  Future<void> getAllBooks(int sectionId, {String? status}) async {
    emit(const ShowAllBooksLoadingState());

    try {
      final queryParams = status != null ? {'status': status} : null;

      final response = await DioHelper.getData(
        url: "Show_All_Books/$sectionId",
        token: saveThing.token,
        qury: queryParams,
      );

      showAllBooksModel = ShowAllBooksModel.fromJson(response.data);
      allBooks = showAllBooksModel?.books;

      emit(ShowAllBooksSuccessState(showAllBooksModel!));
    } catch (error) {
      emit(ShowAllBooksErrorState(error.toString()));
    }
  }

  void filterBooksByStatus(String status) {
    if (allBooks == null) return;

    final filteredBooks = allBooks!
        .where((book) => book.status == status)
        .toList();

    emit(ShowAllBooksFilteredState(filteredBooks));
  }

  void resetFilter() {
    if (showAllBooksModel != null) {
      emit(ShowAllBooksSuccessState(showAllBooksModel!));
    }
  }
}