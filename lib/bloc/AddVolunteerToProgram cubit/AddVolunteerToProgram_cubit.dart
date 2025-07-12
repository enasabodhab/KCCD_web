import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/AddVolunteerToProgram_model.dart';
import 'AddVolunteerToProgram_state.dart';

class AddVolunteerToProgramCubit extends Cubit<AddVolunteerToProgramState>{


  AddVolunteerToProgramCubit() : super(AddVolunteerToProgramInitialState());
  static AddVolunteerToProgramCubit get(context)=> BlocProvider.of(context);
  AddVolunteerToProgramModel? addVolunteerToProgramModel;


  void addVolunteerToProgram({
    required int ProgramID,


  }){
    emit(AddVolunteerToProgramLodingState());

    DioHelper.postData(
      url: AddVolunteerToProgram+'/${saveThing.volunteerId}',
      data:{
        'ProgramID':ProgramID,

      } ,
      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      addVolunteerToProgramModel= AddVolunteerToProgramModel.fromJson(value.data);
      print(addVolunteerToProgramModel!.message);

      emit(AddVolunteerToProgramSuccessState(addVolunteerToProgramModel!));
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


      emit(AddVolunteerToProgramErrorState(errorMessage));
    });

  }



}
