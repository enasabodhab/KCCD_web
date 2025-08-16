abstract class GetAllSponsorshipRequestsState{}
class GetAllSponsorshipRequestsInitialState extends GetAllSponsorshipRequestsState {}

class GetAllSponsorshipRequestsLoadingState extends GetAllSponsorshipRequestsState {}

class GetAllSponsorshipRequestsSuccessState extends GetAllSponsorshipRequestsState {}

class GetAllSponsorshipRequestsErrorState extends GetAllSponsorshipRequestsState {
  final String error;

  GetAllSponsorshipRequestsErrorState(this.error);
}
