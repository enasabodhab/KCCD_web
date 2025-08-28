
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/cancelSubscribeForUser_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'cancelSubscribeForUser_state.dart';

class cancelSubscribeForUserCubit extends Cubit<cancelSubscribeForUserState>{


  cancelSubscribeForUserCubit() : super(cancelSubscribeForUserInitialState());
  static cancelSubscribeForUserCubit get(context)=> BlocProvider.of(context);
  cancelSubscribeForUserModel? CancelSubscribeForUserModel;

  void CancelSubscribeForUser(){
    emit(cancelSubscribeForUserLoadingState());
    DioHelper.deleteData(
      url: cancelSubscribeForUser +'/${saveThing.user_Id}',
      token: saveThing.token,

    ).then((value){

      print("response: ${value.data}");

      CancelSubscribeForUserModel= cancelSubscribeForUserModel.fromJson(value.data);

      emit(cancelSubscribeForUserSuccessState());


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

      emit(cancelSubscribeForUserErrorState(errorMessage));
    }
    );
  }





}
