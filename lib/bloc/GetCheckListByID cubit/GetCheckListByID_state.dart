abstract class GetCheckListByIDState{}
class GetCheckListByIDInitialState extends GetCheckListByIDState {}

class GetCheckListByIDLoadingState extends GetCheckListByIDState {}

class GetCheckListByIDSuccessState extends GetCheckListByIDState {}

class GetCheckListByIDErrorState extends GetCheckListByIDState{
  final String error;

  GetCheckListByIDErrorState(this.error);
}
