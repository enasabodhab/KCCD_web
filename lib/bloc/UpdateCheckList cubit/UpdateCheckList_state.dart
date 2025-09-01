abstract class UpdateCheckListState{}
class UpdateCheckListInitialState extends UpdateCheckListState {}

class UpdateCheckListLoadingState extends UpdateCheckListState {}

class UpdateCheckListSuccessState extends UpdateCheckListState {}

class UpdateCheckListErrorState extends UpdateCheckListState{
  final String error;

  UpdateCheckListErrorState(this.error);
}
