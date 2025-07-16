abstract class GetMyCreatedTasksState{}
class GetMyCreatedTasksInitialState extends GetMyCreatedTasksState {}

class GetMyCreatedTasksLoadingState extends GetMyCreatedTasksState {}

class GetMyCreatedTasksSuccessState extends GetMyCreatedTasksState {}

class GetMyCreatedTasksErrorState extends GetMyCreatedTasksState {
  final String error;

  GetMyCreatedTasksErrorState(this.error);
}
