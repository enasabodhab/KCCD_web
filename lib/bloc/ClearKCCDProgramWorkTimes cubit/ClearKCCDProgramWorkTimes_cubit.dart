
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/ClearKCCDProgramWorkTimes_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'ClearKCCDProgramWorkTimes_state.dart';

class ClearKCCDProgramWorkTimesCubit extends Cubit<ClearKCCDProgramWorkTimesState>{


  ClearKCCDProgramWorkTimesCubit() : super(ClearKCCDProgramWorkTimesInitialState());
  static ClearKCCDProgramWorkTimesCubit get(context)=> BlocProvider.of(context);
  ClearKCCDProgramWorkTimesModel? clearKCCDProgramWorkTimesModel;

  void clearKCCDProgramWorkTimes(){
    emit(ClearKCCDProgramWorkTimesLoadingState());
    DioHelper.deleteData(
      url: ClearKCCDProgramWorkTimes+'/${saveThing.program_Id}',
      token: saveThing.token,

    ).then((value){

      print("response: ${value.data}");

      clearKCCDProgramWorkTimesModel= ClearKCCDProgramWorkTimesModel.fromJson(value.data);

      emit(ClearKCCDProgramWorkTimesSuccessState());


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

      emit(ClearKCCDProgramWorkTimesErrorState(errorMessage));
    }
    );
  }





}
