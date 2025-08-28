
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/UpdateShop_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'UpdateShop_state.dart';

class UpdateShopCubit extends Cubit<UpdateShopState>{


  UpdateShopCubit() : super(UpdateShopInitialState());
  static UpdateShopCubit get(context)=> BlocProvider.of(context);
  UpdateShopModel? updateShopModel;

  void updateShop({
    required List<int> Types,
    required String ShopName,
    required String Address,
    required String PhoneNumber,
    required String LandLineNumber,

  }){
    emit(UpdateShopLoadingState());
    DioHelper.putData(
      url: UpdateShop +'/${saveThing.shopId}',
      token: saveThing.token,
      data: {
        "ShopName": ShopName,
        "Address": Address,
        "PhoneNumber": PhoneNumber,
        "LandLineNumber": LandLineNumber,
        "Types": Types,

             }

    ).then((value){

      print("response: ${value.data}");

      updateShopModel= UpdateShopModel.fromJson(value.data);

      emit(UpdateShopSuccessState());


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

      emit(UpdateShopErrorState(errorMessage));
    }
    );
  }





}
