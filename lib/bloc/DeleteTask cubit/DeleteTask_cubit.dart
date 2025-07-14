import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/DeleteTask_model.dart';
import 'DeleteTask_state.dart';



class DeleteTaskCubit extends Cubit<DeleteTaskState>{


  DeleteTaskCubit() : super(DeleteTaskInitialState());
  static DeleteTaskCubit get(context)=> BlocProvider.of(context);
  DeleteTaskModel? deleteTaskModel;


  void deleteTask(){
    emit(DeleteTaskLodingState());

    DioHelper.deleteData(
      url: DeleteTask+'/${saveThing.task_Id}',


      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      deleteTaskModel=DeleteTaskModel.fromJson(value.data);
      print(deleteTaskModel!.message);

      emit(DeleteTaskSuccessState(deleteTaskModel!));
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


      emit(DeleteTaskErrorState(errorMessage));
    });

  }



}
