
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/deleteRequestSubscription_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'deleteRequestSubscription_state.dart';

class deleteRequestSubscriptionCubit extends Cubit<deleteRequestSubscriptionState>{


  deleteRequestSubscriptionCubit() : super(deleteRequestSubscriptionInitialState());
  static deleteRequestSubscriptionCubit get(context)=> BlocProvider.of(context);
  deleteRequestSubscriptionModel? delete_Request_SubscriptionModel;

  void deleteRequest(){
    emit(deleteRequestSubscriptionLoadingState());
    DioHelper.deleteData(
      url: deleteRequestSubscription +'/${saveThing.requestSubscription_Id}',
      token: saveThing.token,

    ).then((value){

      print("response: ${value.data}");

      delete_Request_SubscriptionModel= deleteRequestSubscriptionModel.fromJson(value.data);

      emit(deleteRequestSubscriptionSuccessState());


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

      emit(deleteRequestSubscriptionErrorState(errorMessage));
    }
    );
  }





}
