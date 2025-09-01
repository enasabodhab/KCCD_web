abstract class SubmitCheckListState{}
class SubmitCheckListInitialState extends SubmitCheckListState {}

class SubmitCheckListLoadingState extends SubmitCheckListState {}

class SubmitCheckListSuccessState extends SubmitCheckListState {}

class SubmitCheckListErrorState extends SubmitCheckListState{
  final String error;

  SubmitCheckListErrorState(this.error);
}
