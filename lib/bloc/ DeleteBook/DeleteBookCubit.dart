import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/DeleteBookModel.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'DeleteBookState.dart';

class DeleteBookCubit extends Cubit<DeleteBookState> {
  DeleteBookCubit() : super(DeleteBookInitialState());

  static DeleteBookCubit get(context) => BlocProvider.of(context);

  DeleteBookModel? deleteBookModel;

  void deleteBook() {
    emit(DeleteBookLoadingState());

    DioHelper.deleteData(
      url: '$DeleteBook/${saveThing.bookId}', // استخدام bookId المخزن
      token: saveThing.token,
    ).then((value) {
      print("response: ${value.data}");

      deleteBookModel = DeleteBookModel.fromJson(value.data);

      emit(DeleteBookSuccessState(deleteBookModel!));
    }).catchError((error) {
      String errorMessage = 'حدث خطأ غير متوقع';

      if (error is DioError) {
        final response = error.response;

        if (response != null && response.data is Map) {
          final data = response.data as Map;

          if (data['message'] != null) {
            errorMessage = data['message'];
          } else if (data['error'] != null) {
            errorMessage = data['error'];
          } else if (data['details'] != null) {
            errorMessage = data['details'];
          }
        } else {
          errorMessage = 'الرد من السيرفر غير مفهوم';
        }
      } else {
        errorMessage = "الرد من السيرفر غير مفهوم ...!";
      }

      print("رسالة الخطأ: $errorMessage");
      print(error.toString());

      emit(DeleteBookErrorState(errorMessage));
    });
  }
}
