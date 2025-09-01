abstract class GetCheckListState{}
class GetCheckListInitialState extends GetCheckListState {}

class GetCheckListLoadingState extends GetCheckListState {}

class GetCheckListSuccessState extends GetCheckListState {}

class GetCheckListErrorState extends GetCheckListState {
  final String error;

  GetCheckListErrorState(this.error);
}
