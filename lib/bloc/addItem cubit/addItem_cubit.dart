import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/addItem_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'addItem_state.dart';

class addItemCubit extends Cubit<addItemState> {
  addItemCubit() : super(addItemInitialState());

  static addItemCubit get(context) =>
      BlocProvider.of(context);

  addItemModel? AddItemModel;

  void AddItem({
    required String name,
    required String description,
    required double unit_price,
    required int initial_quantity,
    required int minimum_quantity,
    required bool is_donation,

    String? donor_name,
     String? donor_phone,

  }) {
    emit(addItemLoadingState());

    DioHelper.postData(
      url: addItem,
      token: saveThing.token,
      data: {
        "name": name,
        "description": description,
        "unit_price": unit_price,
        "initial_quantity": initial_quantity,
        "minimum_quantity": minimum_quantity,
        "is_donation": is_donation,
        "donor_name": donor_name,
        "donor_phone": donor_phone,

      },
    ).then((value) {
      print("response: ${value.data}");

      AddItemModel = addItemModel.fromJson(value.data);

      emit(addItemSuccessState());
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
      emit(addItemErrorState(errorMessage));
    });
  }
}
