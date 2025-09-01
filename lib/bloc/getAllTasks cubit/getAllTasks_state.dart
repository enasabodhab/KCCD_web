abstract class getAllTasksState{}
class getAllTasksInitialState extends getAllTasksState {}

class getAllTasksLoadingState extends getAllTasksState {}

class getAllTasksSuccessState extends getAllTasksState {}

class getAllTasksErrorState extends getAllTasksState {
  final String error;

  getAllTasksErrorState(this.error);
}
