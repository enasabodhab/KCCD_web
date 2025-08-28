import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/borrowings_return_model.dart';
import 'borrowingsReturn_state.dart';

class borrowingsReturnCubit extends Cubit<borrowingsReturnState>{


  borrowingsReturnCubit() : super(borrowingsReturnInitialState());
  static borrowingsReturnCubit get(context)=> BlocProvider.of(context);
  borrowingsReturnModel? BorrowingsReturnModel;


  void borrowingsReturn({
    required String PhysicalState,


  }){
    emit(borrowingsReturnLodingState());

    DioHelper.postData(
      url: BorrowingsReturn+'/${saveThing.bookId}',
      data:{
        'PhysicalState':PhysicalState,

      } ,
      token: saveThing.token,
    ).then((value){
      // print(value.data);
      print("response: ${value.data}");


      BorrowingsReturnModel= borrowingsReturnModel.fromJson(value.data);
      print(BorrowingsReturnModel!.message);

      emit(borrowingsReturnSuccessState(BorrowingsReturnModel!));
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


      emit(borrowingsReturnErrorState(errorMessage));
    });

  }



}
