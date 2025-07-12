import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';
import '../../models/RemoveVolunteerFromProgram_model.dart';
import 'RemoveVolunteerFromProgram_state.dart';
import '../../Save_thing.dart';

class RemoveVolunteerFromProgramCubit extends Cubit<RemoveVolunteerFromProgramState>{


  RemoveVolunteerFromProgramCubit() : super(RemoveVolunteerFromProgramInitialState());
  static RemoveVolunteerFromProgramCubit get(context)=> BlocProvider.of(context);
  RemoveVolunteerFromProgramModel? removeVolunteerFromProgramModel;


  void removeVolunteerFromProgram({
    required int ProgramID,

    required String RemovalReason,


  }){
    emit(RemoveVolunteerFromProgramLodingState());

    DioHelper.deleteData(
      url: RemoveVolunteerFromProgram+'/${saveThing.volunteerId}'+'/${ProgramID}',
      qury: {
        'RemovalReason':RemovalReason,

      } ,

      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      removeVolunteerFromProgramModel=RemoveVolunteerFromProgramModel.fromJson(value.data);
      print(removeVolunteerFromProgramModel!.message);

      emit(RemoveVolunteerFromProgramSuccessState(removeVolunteerFromProgramModel!));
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


      emit(RemoveVolunteerFromProgramErrorState(errorMessage));
    });

  }



}
