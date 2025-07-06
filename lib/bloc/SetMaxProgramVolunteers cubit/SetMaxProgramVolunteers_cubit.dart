import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/SetMaxProgramVolunteers_model.dart';
import 'SetMaxProgramVolunteers_state.dart';

class SetMaxProgramVolunteersCubit extends Cubit<SetMaxProgramVolunteersState>{


  SetMaxProgramVolunteersCubit() : super(SetMaxProgramVolunteersInitialState());
  static SetMaxProgramVolunteersCubit get(context)=> BlocProvider.of(context);
  SetMaxVolunteersModel? setMaxVolunteersModel;


  void SetMaxVolunteers({
    required String max_volunteers,


  }){
    emit(SetMaxProgramVolunteersLodingState());

    DioHelper.postData(
      url: SetMaxProgramVolunteers,
      data:{
        'kccd_program_id':saveThing.program_Id,
        'max_volunteers':max_volunteers,

      } ,
      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      setMaxVolunteersModel= SetMaxVolunteersModel.fromJson(value.data);
      print(setMaxVolunteersModel!.message);

      emit(SetMaxProgramVolunteersSuccessState(setMaxVolunteersModel!));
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


      emit(SetMaxProgramVolunteersErrorState(errorMessage));
    });

  }



}
