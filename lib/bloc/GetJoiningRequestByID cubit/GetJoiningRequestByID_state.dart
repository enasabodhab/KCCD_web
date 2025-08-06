abstract class GetJoiningRequestByIDState{}
class GetJoiningRequestByIDInitialState extends GetJoiningRequestByIDState {}

class GetJoiningRequestByIDLoadingState extends GetJoiningRequestByIDState {}

class GetJoiningRequestByIDSuccessState extends GetJoiningRequestByIDState {}

class GetJoiningRequestByIDErrorState extends GetJoiningRequestByIDState {
  final String error;

  GetJoiningRequestByIDErrorState(this.error);
}
