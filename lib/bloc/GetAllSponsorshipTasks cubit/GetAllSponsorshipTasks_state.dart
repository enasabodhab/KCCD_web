abstract class GetAllSponsorshipTasksState{}
class GetAllSponsorshipTasksInitialState extends GetAllSponsorshipTasksState {}

class GetAllSponsorshipTasksLoadingState extends GetAllSponsorshipTasksState {}

class GetAllSponsorshipTasksSuccessState extends GetAllSponsorshipTasksState {}

class GetAllSponsorshipTasksErrorState extends GetAllSponsorshipTasksState {
  final String error;

  GetAllSponsorshipTasksErrorState(this.error);
}
