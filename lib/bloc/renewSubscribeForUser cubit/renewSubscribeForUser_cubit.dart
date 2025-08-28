
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/renewSubscribeForUser%20cubit/renewSubscribeForUser_state.dart';

import '../../Save_thing.dart';
import '../../models/renewSubscribeForUser_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';

class renewSubscribeForUserCubit extends Cubit<renewSubscribeForUserState>{


  renewSubscribeForUserCubit() : super(renewSubscribeForUserInitialState());
  static renewSubscribeForUserCubit get(context)=> BlocProvider.of(context);
  renewSubscribeForUserModel? RenewSubscribeForUserModel;

  void RenewSubscribeForUser(){
    emit(renewSubscribeForUserLoadingState());
    DioHelper.postData(
      url: renewSubscribeForUser +'/${saveThing.user_Id}',
      token: saveThing.token,

    ).then((value){

      print("response: ${value.data}");

      RenewSubscribeForUserModel= renewSubscribeForUserModel.fromJson(value.data);

      emit(renewSubscribeForUserSuccessState());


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
          }
        } else {
          errorMessage = 'الرد من السيرفر غير مفهوم';
        }
      } else {
        errorMessage = "الرد من السيرفر غير مفهوم ...!";
      }

      print("رسالة الخطأ: $errorMessage");
      print("رسالة الخطأ: $errorMessage");
      print("رسالة الخطأ: $errorMessage");
      print(error.toString());

      emit(renewSubscribeForUserErrorState(errorMessage));
    }
    );
  }





}
