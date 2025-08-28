import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/ActivateDetection_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'ActivateDetection_state.dart';

class ActivateDetectionCubit extends Cubit<ActivateDetectionState> {
  ActivateDetectionCubit() : super(ActivateDetectionInitialState());

  static ActivateDetectionCubit get(context) =>
      BlocProvider.of(context);

  ActivateDetectionModel? activateInspectionModel;

  void activateDetection({
    required List<String> classifications,
    required List<int> rejectionReasonIDs,
    required String dueDate,
    required String description,
  }) {
    emit(ActivateDetectionLoadingState());

    DioHelper.postData(
      url: ActivateDetection, // ضع هنا اسم الـ endpoint
      token: saveThing.token,
      data: {
        "Classifications": classifications,
        "RejectionReasonIDs": rejectionReasonIDs,
        "DueDate": dueDate,
        "Description": description,
      },
    ).then((value) {
      print("response: ${value.data}");

      activateInspectionModel =
          ActivateDetectionModel.fromJson(value.data);

      emit(ActivateDetectionSuccessState());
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
          } else if (data['errors'] != null && data['errors'] is Map) {
            // معالجة errors القادمة من السيرفر
            Map<String, dynamic> errorsMap = data['errors'];
            List<String> allErrors = [];

            errorsMap.forEach((key, value) {
              if (value is List) {
                allErrors.addAll(value.map((e) => e.toString()));
              } else {
                allErrors.add(value.toString());
              }
            });

            // دمج الرسائل في نص واحد
            errorMessage = allErrors.join(" - ");
          }        } else {
          errorMessage = 'الرد من السيرفر غير مفهوم';
        }
      } else {
        errorMessage = "الرد من السيرفر غير مفهوم ...!";
      }

      print("رسالة الخطأ: $errorMessage");
      emit(ActivateDetectionErrorState(errorMessage));
    });
  }
}
