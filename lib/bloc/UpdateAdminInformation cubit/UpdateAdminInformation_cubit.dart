import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/UpdateAdminInformation_model.dart';
import 'UpdateAdminInformation_state.dart';

class UpdateAdminInformationCubit extends Cubit<UpdateAdminInformationState>{


  UpdateAdminInformationCubit() : super(UpdateAdminInformationInitialState());
  static UpdateAdminInformationCubit get(context)=> BlocProvider.of(context);
  UpdateAdminInformationModel? updateAdminInformationModel;


  void updateAdminInformation({
    required String FullName,
    required String email,
    required String password,

  }){
    emit(UpdateAdminInformationLodingState());

    DioHelper.postData(
      url: UpdateAdminInformation+'/${saveThing.admin_Id}',
      data:{
        'FullName':FullName,
        'email':email,
        'password':password,
      } ,
      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      updateAdminInformationModel= UpdateAdminInformationModel.fromJson(value.data);
      print(updateAdminInformationModel!.message);

      emit(UpdateAdminInformationSuccessState(updateAdminInformationModel!));
    })
        .catchError((error){

      //
      // print(error.toString());
      // print(error.toString());
      // print(error.toString());
      // print(" Error: ${error.toString()}");
      // print(error.toString());
      // print("response: ${error.response!}");
      // print("response: ${error.data}");
      // print("response: ${error.data}");
      //
      // // addAdminModel2= AddAdminModel.fromJson(error.response!.data);
      //
      // emit(AddAdminErrorState(error.toString()));
      String errorMessage = 'حدث خطأ غير متوقع';

      if (error is DioError) {
        final response = error.response;

        if (response != null && response.data is Map) {
          final data = response.data as Map;

          if (data['message'] != null) {
            errorMessage = data['message'];
          } else if (data['error'] != null) {
            errorMessage = data['error'];
          } else if (data['errors'] != null && data['errors']['email'] != null) {
            errorMessage = data['errors']['email'][0];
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


      emit(UpdateAdminInformationErrorState(errorMessage));
    });

  }



}
