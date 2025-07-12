import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/DeleteVolunteerPermanently_model.dart';
import 'DeleteVolunteerPermanently_state.dart';


class DeleteVolunteerPermanentlyCubit extends Cubit<DeleteVolunteerPermanentlyState>{


  DeleteVolunteerPermanentlyCubit() : super(DeleteVolunteerPermanentlyInitialState());
  static DeleteVolunteerPermanentlyCubit get(context)=> BlocProvider.of(context);
  DeleteVolunteerPermanentlyModel? deleteVolunteerPermanentlyModel;


  void deleteVolunteerPermanently({

    required String RemovalReason,


  }){
    emit(DeleteVolunteerPermanentlyLodingState());

    DioHelper.deleteData(
      url: DeleteVolunteerPermanently+'/${saveThing.volunteerId}',
      qury: {
        'RemovalReason':RemovalReason,

      } ,

      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      deleteVolunteerPermanentlyModel=DeleteVolunteerPermanentlyModel.fromJson(value.data);
      print(deleteVolunteerPermanentlyModel!.message);

      emit(DeleteVolunteerPermanentlySuccessState(deleteVolunteerPermanentlyModel!));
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


      emit(DeleteVolunteerPermanentlyErrorState(errorMessage));
    });

  }



}
