abstract class renewSubscribeForUserState{}
class renewSubscribeForUserInitialState extends renewSubscribeForUserState {}

class renewSubscribeForUserLoadingState extends renewSubscribeForUserState {}

class renewSubscribeForUserSuccessState extends renewSubscribeForUserState {}

class renewSubscribeForUserErrorState extends renewSubscribeForUserState{
  final String error;

  renewSubscribeForUserErrorState(this.error);
}
