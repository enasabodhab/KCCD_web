import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/CreateTask_model.dart';
import 'CreateTask_state.dart';


class CreateTaskCubit extends Cubit<CreateTaskState>{


  CreateTaskCubit() : super(CreateTaskInitialState());
  static CreateTaskCubit get(context)=> BlocProvider.of(context);
  CreateTaskModel? createTaskModel;


  void createTask({
    required String Title,
    required String Description,
    required String DueDate,



  }){
    emit(CreateTaskLodingState());

    DioHelper.postData(
      url: CreateTask,
      data:{
        'Title':Title,
        'Description':Description,
        'DueDate':DueDate,


      } ,
      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      createTaskModel= CreateTaskModel.fromJson(value.data);
      print(createTaskModel!.message);

      emit(CreateTaskSuccessState(createTaskModel!));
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


      emit(CreateTaskErrorState(errorMessage));
    });

  }



}
