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
    print(loginModel!.role.RoleID);
    print(loginModel!.role.RoleName);
    emit(LoginSuccessState(loginModel!));
  }).catchError((error){


    print(error.toString());
    print(error.toString());
    print(error.toString());
    print("Login Error: ${error.toString()}");
    print(error.toString());

    emit(LoginErrorState(error.toString()));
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