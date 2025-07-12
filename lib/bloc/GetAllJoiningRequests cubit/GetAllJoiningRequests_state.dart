abstract class GetAllJoiningRequestsStates{}
class GetAllJoiningRequestsInitialState extends GetAllJoiningRequestsStates {}

class GetAllJoiningRequestsLoadingState extends GetAllJoiningRequestsStates {}

class GetAllJoiningRequestsSuccessState extends GetAllJoiningRequestsStates {}

class GetAllJoiningRequestsErrorState extends GetAllJoiningRequestsStates {
  final String error;

  GetAllJoiningRequestsErrorState(this.error);
}
