abstract class GetSponsorshipRequestByIDState{}
class GetSponsorshipRequestByIDInitialState extends GetSponsorshipRequestByIDState {}

class GetSponsorshipRequestByIDLoadingState extends GetSponsorshipRequestByIDState {}

class GetSponsorshipRequestByIDSuccessState extends GetSponsorshipRequestByIDState {}

class GetSponsorshipRequestByIDErrorState extends GetSponsorshipRequestByIDState {
  final String error;

  GetSponsorshipRequestByIDErrorState(this.error);
}
