abstract class GetSchoolBagsState {}

class GetSchoolBagsInitialState extends GetSchoolBagsState {}

class GetSchoolBagsLoadingState extends GetSchoolBagsState {}

class GetSchoolBagsSuccessState extends GetSchoolBagsState {}

class GetSchoolBagsErrorState extends GetSchoolBagsState {
  final String error;
  GetSchoolBagsErrorState(this.error);
}
