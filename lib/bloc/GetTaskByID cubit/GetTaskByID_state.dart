abstract class GetTaskByIDState{}
class GetTaskByIDInitialState extends GetTaskByIDState {}

class GetTaskByIDLoadingState extends GetTaskByIDState {}

class GetTaskByIDSuccessState extends GetTaskByIDState {}

class GetTaskByIDErrorState extends GetTaskByIDState {
  final String error;

  GetTaskByIDErrorState(this.error);
}
