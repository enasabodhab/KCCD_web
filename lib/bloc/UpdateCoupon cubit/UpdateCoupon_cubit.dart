
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/UpdateCoupon_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'UpdateCoupon_state.dart';

class UpdateCouponCubit extends Cubit<UpdateCouponState>{


  UpdateCouponCubit() : super(UpdateCouponInitialState());
  static UpdateCouponCubit get(context)=> BlocProvider.of(context);
  UpdateCouponModel? updateCouponModel;

  void updateCoupon({
    required int CouponCount,
    required int CouponValue,


  }){
    emit(UpdateCouponLoadingState());
    DioHelper.putData(
        url: UpdateCoupon +'/${saveThing.couponId}',
        token: saveThing.token,
        data: {
          "CouponCount": CouponCount,
          "CouponValue": CouponValue,


        }

    ).then((value){

      print("response: ${value.data}");

      updateCouponModel= UpdateCouponModel.fromJson(value.data);

      emit(UpdateCouponSuccessState());


    }
    ).catchError((error){

      String errorMessage = 'حدث خطأ غير متوقع';

      if (error is DioError) {
        final response = error.response;

        if (response != null && response.data is Map) {
          final data = response.data as Map;

          if (data['message'] != null) {
            errorMessage = data['message'];
          } else if (data['error'] != null) {
            errorMessage = data['error'];
          }else if (data['details'] != null) {
            errorMessage = data['details'];
          }else if (data['errors'] != null && data['errors'] is Map) {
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
          }
        } else {
          errorMessage = 'الرد من السيرفر غير مفهوم';
        }
      } else {
        errorMessage = "الرد من السيرفر غير مفهوم ...!";
      }

      print("رسالة الخطأ: $errorMessage");

      print(error.toString());

      emit(UpdateCouponErrorState(errorMessage));
    }
    );
  }





}
