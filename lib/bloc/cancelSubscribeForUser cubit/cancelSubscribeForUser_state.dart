abstract class cancelSubscribeForUserState{}
class cancelSubscribeForUserInitialState extends cancelSubscribeForUserState {}

class cancelSubscribeForUserLoadingState extends cancelSubscribeForUserState {}

class cancelSubscribeForUserSuccessState extends cancelSubscribeForUserState {}

class cancelSubscribeForUserErrorState extends cancelSubscribeForUserState{
  final String error;

  cancelSubscribeForUserErrorState(this.error);
}
