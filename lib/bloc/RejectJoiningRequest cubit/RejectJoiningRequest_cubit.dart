import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/RejectJoiningRequest_model.dart';
import 'RejectJoiningRequest_state.dart';

class RejectJoiningRequestCubit extends Cubit<RejectJoiningRequestState>{


  RejectJoiningRequestCubit() : super(RejectJoiningRequestInitialState());
  static RejectJoiningRequestCubit get(context)=> BlocProvider.of(context);
  RejectJoiningRequestModel? rejectJoiningRequestModel;


  void rejectJoiningRequest(){
    emit(RejectJoiningRequestLodingState());

    DioHelper.postData(
      url: RejectJoiningRequest+'/${saveThing.volunteerRequest_Id}',

      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      rejectJoiningRequestModel= RejectJoiningRequestModel.fromJson(value.data);
      print(rejectJoiningRequestModel!.message);

      emit(RejectJoiningRequestSuccessState(rejectJoiningRequestModel!));
    })
        .catchError((error){


      String errorMessage = 'حدث خطأ غير متوقع';

      if (error is DioError) {
        final response = error.response;

        if (response != null && response.data is Map) {
          final data = response.data as Map;

          if (data['message'] != null) {
            errorMessage = data['message'];
          } else if (data['error'] != null) {
            errorMessage = data['error'];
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


      emit(RejectJoiningRequestErrorState(errorMessage));
    });

  }



}
