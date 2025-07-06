import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/UpdateMaxProgramVolunteers_model.dart';
import 'UpdateMaxProgramVolunteers_state.dart';

class UpdateMaxProgramVolunteersCubit extends Cubit<UpdateMaxProgramVolunteersState>{


  UpdateMaxProgramVolunteersCubit() : super(UpdateMaxProgramVolunteersInitialState());
  static UpdateMaxProgramVolunteersCubit get(context)=> BlocProvider.of(context);
  UpdateMaxProgramVolunteersModel? updateMaxProgramVolunteersModel;


  void UpdateMaxVolunteers({
    required String max_volunteers,


  }){
    emit(UpdateMaxProgramVolunteersLodingState());

    DioHelper.postData(
      url: UpdateMaxProgramVolunteers+'/${saveThing.program_Id}',
      data:{

        'max_volunteers':max_volunteers,

      } ,
      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      updateMaxProgramVolunteersModel= UpdateMaxProgramVolunteersModel.fromJson(value.data);
      print(updateMaxProgramVolunteersModel!.message);

      emit(UpdateMaxProgramVolunteersSuccessState(updateMaxProgramVolunteersModel!));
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


      emit(UpdateMaxProgramVolunteersErrorState(errorMessage));
    });

  }



}
