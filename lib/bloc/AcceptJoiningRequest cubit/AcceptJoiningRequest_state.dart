abstract class AcceptJoiningRequestState {}

class AcceptJoiningRequestInitialState extends AcceptJoiningRequestState {}

class AcceptJoiningRequestLoadingState extends AcceptJoiningRequestState {}

class AcceptJoiningRequestSuccessState extends AcceptJoiningRequestState {
  final String message;

  AcceptJoiningRequestSuccessState(this.message);
}

class AcceptJoiningRequestSomeProgramsFullState extends AcceptJoiningRequestState {
  final String message;
  final List<String> fullPrograms;
  final String note;

  AcceptJoiningRequestSomeProgramsFullState({
    required this.message,
    required this.fullPrograms,
    required this.note,
  });
}

class AcceptJoiningRequestForceRejectedState extends AcceptJoiningRequestState {
  final String message;
  final String? note;

  AcceptJoiningRequestForceRejectedState({
    required this.message,
    this.note,
  });
}

class AcceptJoiningRequestErrorState extends AcceptJoiningRequestState {
  final String error;

  AcceptJoiningRequestErrorState(this.error);
}
