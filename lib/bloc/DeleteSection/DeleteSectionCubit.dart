import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/DeleteSectionModel.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'DeleteSectionState.dart';

class DeleteSectionCubit extends Cubit<DeleteSectionState> {
  DeleteSectionCubit() : super(DeleteSectionInitialState());

  static DeleteSectionCubit get(context) => BlocProvider.of(context);

  DeleteSectionModel? deleteSectionModel;

  void deleteSection() {
    emit(DeleteSectionLoadingState());

    DioHelper.deleteData(
      url: '$DeleteSection/${saveThing.sectionId}', // استخدام sectionId المخزن
      token: saveThing.token, // إذا كان التوكن مطلوب
    ).then((value) {
      print("response: ${value.data}");

      deleteSectionModel = DeleteSectionModel.fromJson(value.data);

      emit(DeleteSectionSuccessState(deleteSectionModel!));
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

      emit(DeleteSectionErrorState(errorMessage));
    });
  }
}
