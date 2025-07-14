abstract class GetMyCreatedTasksStates{}
class GetMyCreatedTasksInitialState extends GetMyCreatedTasksStates {}

class GetMyCreatedTasksLoadingState extends GetMyCreatedTasksStates {}

class GetMyCreatedTasksSuccessState extends GetMyCreatedTasksStates {}

class GetMyCreatedTasksErrorState extends GetMyCreatedTasksStates {
  final String error;

  GetMyCreatedTasksErrorState(this.error);
}
