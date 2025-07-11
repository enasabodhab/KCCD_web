
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/DeleteAdmin_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'DeleteAdmin_state.dart';

class DeleteAdminCubit extends Cubit<DeleteAdminState>{


  DeleteAdminCubit() : super(DeleteAdminInitialState());
  static DeleteAdminCubit get(context)=> BlocProvider.of(context);
  DeleteAdminModel? deleteAdminModel;

  void deleteAdmin(){
    emit(DeleteAdminLoadingState());
    DioHelper.deleteData(
      url: DeleteAdmin+'/${saveThing.admin_Id}',
      token: saveThing.token,

    ).then((value){

      print("response: ${value.data}");

      deleteAdminModel= DeleteAdminModel.fromJson(value.data);

          emit(DeleteAdminSuccessState());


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

      emit(DeleteAdminErrorState(errorMessage));
    }
    );
  }





}
