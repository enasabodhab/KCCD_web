
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/ApproveRequestSubscription_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'ApproveRequestSubscription_state.dart';

class ApproveRequestSubscriptionCubit extends Cubit<ApproveRequestSubscriptionState>{


  ApproveRequestSubscriptionCubit() : super(ApproveRequestSubscriptionInitialState());
  static ApproveRequestSubscriptionCubit get(context)=> BlocProvider.of(context);
  ApproveRequestSubscriptionModel? approveRequestSubscriptionModel;

  void approveRequestSubscription(){
    emit(ApproveRequestSubscriptionLoadingState());
    DioHelper.postData(
      url: ApproveRequestSubscription +'/${saveThing.requestSubscription_Id}',
      token: saveThing.token,

    ).then((value){

      print("response: ${value.data}");

      approveRequestSubscriptionModel= ApproveRequestSubscriptionModel.fromJson(value.data);

      emit(ApproveRequestSubscriptionSuccessState());


    }
    ).catchError((error){

      String errorMessage = 'حدث خطأ غير متوقع';

      if (error is DioError) {
        final response = error.response;

        if (response != null && response.data is Map) {
          final data = response.data as Map;

          if (data['message'] != null) {
            errorMessage = data['message'];
          } else if (data['error'] != null) {
            errorMessage = data['error'];
          }else if (data['details'] != null) {
            errorMessage = data['details'];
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
      print(error.toString());

      emit(ApproveRequestSubscriptionErrorState(errorMessage));
    }
    );
  }





}
