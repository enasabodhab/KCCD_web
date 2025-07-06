import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/Save_thing.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../models/SetKCCDProgramWorkTimes_model.dart';
import '../../screens/Super Admin/ProgramDetailsScreen.dart';
import 'SetKCCDProgramWorkTimes_state.dart';

class SetKCCDProgramWorkTimesCubit extends Cubit<SetKCCDProgramWorkTimesState>{


  SetKCCDProgramWorkTimesCubit() : super(SetKCCDProgramWorkTimesInitialState());
  static SetKCCDProgramWorkTimesCubit get(context)=> BlocProvider.of(context);
  SetKCCDProgramWorkTimesModel? setKCCDProgramWorkTimesModel;

  void setKCCDProgramWorkTimes({
    // required int programId,
    required List<WorkTime> workTimes,
  }){
    emit(SetKCCDProgramWorkTimesLodingState());
    final data = {
      "KCCDProgramID": saveThing.program_Id,
      "WorkTimes": workTimes.map((w) => w.toJson()).toList(),
    };
    // FormData data = FormData.fromMap({
    //   'KCCDProgramID': saveThing.program_Id,
    //   "WorkTimes": workTimes.map((w) => w.toJson()).toList(),
    // });

    print("Data to be sent:");
    print(jsonEncode(data));
    print("Data to be sent:");
    print(jsonEncode(data));

    DioHelper.postData(
      url: SetKCCDProgramWorkTimes,
      data: data,
      token: saveThing.token,
    ).then((value){
      print("response: ${value.data}");


      setKCCDProgramWorkTimesModel= SetKCCDProgramWorkTimesModel.fromJson(value.data);
      print(setKCCDProgramWorkTimesModel!.message);

      emit(SetKCCDProgramWorkTimesSuccessState(setKCCDProgramWorkTimesModel!));
    }).catchError((error){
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


      print(error.toString());
      print(error.toString());
      print(error.toString());
      print(" Error: ${error.toString()}");
      print(error.toString());

      emit(SetKCCDProgramWorkTimesErrorState(errorMessage));
    });

  }

}

