import 'package:kccd_web/models/login_model.dart';

abstract class LoginState{}
class LoginInitialState extends LoginState{}

class LoginLodingState extends LoginState{}

class LoginSuccessState extends LoginState{
   final LoginModel loginModel;
  LoginSuccessState(this.loginModel);
}

class LoginErrorState extends LoginState{

  final String error;
  LoginErrorState(this.error);
}

class ChangPasswordVisibilityState extends LoginState{}
