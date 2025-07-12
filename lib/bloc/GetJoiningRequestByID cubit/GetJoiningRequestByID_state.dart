abstract class GetJoiningRequestByIDStates{}
class GetJoiningRequestByIDInitialState extends GetJoiningRequestByIDStates {}

class GetJoiningRequestByIDLoadingState extends GetJoiningRequestByIDStates {}

class GetJoiningRequestByIDSuccessState extends GetJoiningRequestByIDStates {}

class GetJoiningRequestByIDErrorState extends GetJoiningRequestByIDStates {
  final String error;

  GetJoiningRequestByIDErrorState(this.error);
}
