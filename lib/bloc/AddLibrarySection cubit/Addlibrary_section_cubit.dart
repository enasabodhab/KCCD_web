import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/AddLibrarySectionModel.dart';
import 'AddLibrarySectionState.dart';


class AddSectionCubit extends Cubit<AddSectionState> {
  AddSectionCubit() : super(AddSectionInitialState());

  static AddSectionCubit get(context) => BlocProvider.of(context);

  AddSectionModel? addSectionModel;

  void addSection({
    required String SectionName,
    required String description,
  }) {
    emit(AddSectionLoadingState());

    FormData formData = FormData.fromMap({
      'SectionName': SectionName,
      'description': description,
    });

    DioHelper.postData(
      url: ADD_SECTION,
      data: formData,
      token: saveThing.token,
    ).then((value) {
      print("Response: ${value.data}");

      addSectionModel = AddSectionModel.fromJson(value.data);
      print(addSectionModel!.message);

      emit(AddSectionSuccessState(addSectionModel!));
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
          } else if (data['errors'] != null && data['errors']['SectionName'] != null) {
            errorMessage = data['errors']['SectionName'][0];
          }
        } else {
          errorMessage = 'الرد من السيرفر غير مفهوم';
        }
      }

      print("رسالة الخطأ: $errorMessage");
      emit(AddSectionErrorState(errorMessage));
    });
  }
}
