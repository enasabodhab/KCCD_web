abstract class GetAllShopsState{}
class GetAllShopsInitialState extends GetAllShopsState {}

class GetAllShopsLoadingState extends GetAllShopsState {}

class GetAllShopsSuccessState extends GetAllShopsState {}

class GetAllShopsErrorState extends GetAllShopsState {
  final String error;

  GetAllShopsErrorState(this.error);
}
