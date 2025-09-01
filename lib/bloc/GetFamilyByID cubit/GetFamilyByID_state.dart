abstract class GetFamilyByIDState{}
class GetFamilyByIDInitialState extends GetFamilyByIDState {}

class GetFamilyByIDLoadingState extends GetFamilyByIDState {}

class GetFamilyByIDSuccessState extends GetFamilyByIDState {}

class GetFamilyByIDErrorState extends GetFamilyByIDState{
  final String error;

  GetFamilyByIDErrorState(this.error);
}
