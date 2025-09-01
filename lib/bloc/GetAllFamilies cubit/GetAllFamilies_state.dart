abstract class GetAllFamiliesState{}
class GetAllFamiliesInitialState extends GetAllFamiliesState {}

class GetAllFamiliesLoadingState extends GetAllFamiliesState {}

class GetAllFamiliesSuccessState extends GetAllFamiliesState {}

class GetAllFamiliesErrorState extends GetAllFamiliesState {
  final String error;

  GetAllFamiliesErrorState(this.error);
}
