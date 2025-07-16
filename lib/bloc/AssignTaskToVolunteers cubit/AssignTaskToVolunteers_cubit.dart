import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/AssignTaskToVolunteers_model.dart';
import 'AssignTaskToVolunteers_state.dart';


class AssignTaskToVolunteersCubit extends Cubit<AssignTaskToVolunteersState>{


  AssignTaskToVolunteersCubit() : super(AssignTaskToVolunteersInitialState());
  static AssignTaskToVolunteersCubit get(context)=> BlocProvider.of(context);
  AssignTaskToVolunteersModel? assignTaskToVolunteersModel;


  void assignTaskToVolunteers({
     List<int>? volunteer_ids,
    required bool assign_to_all,

  }){
    emit(AssignTaskToVolunteersLodingState());

    DioHelper.postData(
      url: AssignTaskToVolunteers+'/${saveThing.task_Id}',
      data:{
        // if (assign_to_all != null)
          'assign_to_all':assign_to_all,
        if (volunteer_ids != null)

          'volunteer_ids':volunteer_ids,


      } ,
      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");

      print("assign_to_all: ${assign_to_all}");
      print("volunteer_ids: ${volunteer_ids}");

      print("response: ${value.data}");



      assignTaskToVolunteersModel= AssignTaskToVolunteersModel.fromJson(value.data);
      print(assignTaskToVolunteersModel!.message);

      emit(AssignTaskToVolunteersSuccessState(assignTaskToVolunteersModel!));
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
        errorMessage = "الرد من السيرفر غير مفهوم...!";
      }

      print("رسالة الخطأ: $errorMessage");
      print("رسالة الخطأ: $errorMessage");
      print("رسالة الخطأ: $errorMessage");


      emit(AssignTaskToVolunteersErrorState(errorMessage));
    });

  }



}
