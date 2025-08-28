import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/updateItemQuantity%20cubit/updateItemQuantity_state.dart';

import '../../Save_thing.dart';
import '../../models/updateItemQuantity_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';

class updateItemQuantityCubit extends Cubit<updateItemQuantityState> {
  updateItemQuantityCubit() : super(updateItemQuantityInitialState());

  static updateItemQuantityCubit get(context) =>
      BlocProvider.of(context);

  updateItemQuantityModel? UpdateItemQuantityModel;

  void UpdateItemQuantity({
    required double unit_price,
    required int quantity,
    required bool is_donation,

    String? donor_name,
    String? donor_phone,

  }) {
    emit(updateItemQuantityLoadingState());

    DioHelper.patchData(
      url: updateItemQuantity+'/${saveThing.Item_Id}',
      token: saveThing.token,
      data: {
        "quantity": quantity,
        "unit_price": unit_price,
        "action":  "set",
        "is_donation": is_donation,
        "donor_name": donor_name,
        "donor_phone": donor_phone,

      },
    ).then((value) {
      print("response: ${value.data}");

      UpdateItemQuantityModel = updateItemQuantityModel.fromJson(value.data);

      emit(updateItemQuantitySuccessState());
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
      emit(updateItemQuantityErrorState(errorMessage));
    });
  }
}
