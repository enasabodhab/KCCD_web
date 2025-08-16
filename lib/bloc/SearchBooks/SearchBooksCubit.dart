import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

import '../../models/SearchBooksModel.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'SearchBooksState.dart';

class SearchBooksCubit extends Cubit<SearchBooksState> {
  SearchBooksCubit() : super(SearchBooksInitialState());

  static SearchBooksCubit get(context) => BlocProvider.of(context);

  Future<void> searchBooks(String title, {String? token}) async {
    emit(SearchBooksLoadingState());

    try {
      final response = await DioHelper.getData(
        url: 'books/search',
        qury: {"title": title},
        token: token,
        lang: 'ar',
      );

      final searchBooksModel = SearchBooksModel.fromJson(response.data);
      emit(SearchBooksSuccessState(searchBooksModel));
    } on DioException catch (e) {
      emit(SearchBooksErrorState(
          e.response?.data['message'] ?? "فشل البحث عن الكتب"));
    } catch (e) {
      emit(SearchBooksErrorState("خطأ غير متوقع: $e"));
    }
  }
}
