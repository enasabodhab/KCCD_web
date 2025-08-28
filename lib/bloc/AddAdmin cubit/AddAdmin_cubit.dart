import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/AddAdmin_model.dart';
import 'AddAdmin_state.dart';

class AddAdminCubit extends Cubit<AddAdminState>{


  AddAdminCubit() : super(AddAdminInitialState());
  static AddAdminCubit get(context)=> BlocProvider.of(context);
  AddAdminModel? addAdminModel;


  void AddAdmin({
    required String FirstName,
    required String FatherName,
    required String LastName,

    required String email,
    required String password,
    required int program_id,

  }){
    emit(AddAdminLodingState());

    DioHelper.postData(
      url: ADDADMIN,
      data:{
        'FirstName':FirstName,
        'FatherName':FatherName,
        'LastName':LastName,
        'email':email,
        'password':password,
        'program_id':program_id,
      } ,
      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      addAdminModel= AddAdminModel.fromJson(value.data);
      print(addAdminModel!.message);

      emit(AddAdminSuccessState(addAdminModel!));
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
          } else if (data['errors'] != null && data['errors']['email'] != null) {
            errorMessage = data['errors']['email'][0];
          }
        } else {
          errorMessage = 'الرد من السيرفر غير مفهوم';
        }
      } else {
        errorMessage = "هذا البريد الإلكتروني مستخدم من قبل";
      }

      print("رسالة الخطأ: $errorMessage");
      print("رسالة الخطأ: $errorMessage");
      print("رسالة الخطأ: $errorMessage");


      emit(AddAdminErrorState(errorMessage));
    });

  }



}
