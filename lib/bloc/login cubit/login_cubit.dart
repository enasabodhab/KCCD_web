import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/login%20cubit/login_state.dart';
import 'package:kccd_web/models/login_model.dart' ;
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

class LoginCubit extends Cubit<LoginState>{


    LoginCubit() : super(LoginInitialState());
static LoginCubit get(context)=> BlocProvider.of(context);
    LoginModel? loginModel;

void login({
  required String email,
  required String password,

}){
  emit(LoginLodingState());

  DioHelper.postData(
      url: LOGIN,
  data:{
        'identifier':email,
        'password':password,
  } ,
  ).then((value){
     // print(value.data);
    print("response: ${value.data}");


     loginModel= LoginModel.fromJson(value.data);
    print(loginModel!.message);
    print(loginModel!.roles.first.RoleID);
    print(loginModel!.roles.first.RoleName);

    emit(LoginSuccessState(loginModel!));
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
      errorMessage = "هذا البريد الإلكتروني مستخدم من قبل";
    }


    print(error.toString());
    print(error.toString());
    print(error.toString());
    print("Login Error: ${error.toString()}");
    print(error.toString());

    emit(LoginErrorState(errorMessage));
  });

}

IconData suffix = Icons.visibility_outlined;
bool isPassword = true;
void changPasswordVisibility(){
  isPassword = !isPassword ;

  suffix = isPassword ?Icons.visibility_outlined: Icons.visibility_off_outlined;

  emit(ChangPasswordVisibilityState());
}

}
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:kccd_web/bloc/login cubit/login_state.dart';
// import 'package:kccd_web/models/login_model.dart';
// import 'package:kccd_web/shared/network/end_point.dart';
// import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';
// import 'package:dio/dio.dart';
//
// class LoginCubit extends Cubit<LoginState> {
//   LoginCubit() : super(LoginInitialState());
//
//   static LoginCubit get(context) => BlocProvider.of(context);
//
//   LoginModel? loginModel;
//
//   void login({
//     required String email,
//     required String password,
//   }) async {
//     emit(LoginLodingState());
//
//     try {
//       final response = await DioHelper.postData(
//         url: LOGIN,
//         data: {
//           'identifier': email, // أو 'email' حسب الـ API
//           'password': password,
//         },
//       );
//
//       print("response: ${response.data}");
//       loginModel = LoginModel.fromJson(response.data);
//       print(loginModel!.message);
//       print(loginModel!.role.RoleID);
//       print(loginModel!.role.RoleName);
//
//       emit(LoginSuccessState(loginModel!));
//     } on DioException catch (e) {
//       print('Error details: ${e.response?.data}');
//       print('Error status: ${e.response?.statusCode}');
//       print('Error message: ${e.message}');
//       emit(LoginErrorState(e.message ?? 'Login failed'));
//     } catch (e) {
//       print('Unexpected Error: $e');
//       emit(LoginErrorState('Unexpected error occurred'));
//     }
//   }
//
//   IconData suffix = Icons.visibility_outlined;
//   bool isPassword = true;
//
//   void changPasswordVisibility() {
//     isPassword = !isPassword;
//     suffix = isPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined;
//     emit(ChangPasswordVisibilityState());
//   }
// }
