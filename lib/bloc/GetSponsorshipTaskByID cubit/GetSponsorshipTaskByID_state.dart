abstract class GetSponsorshipTaskByIDState{}
class GetSponsorshipTaskByIDInitialState extends GetSponsorshipTaskByIDState {}

class GetSponsorshipTaskByIDLoadingState extends GetSponsorshipTaskByIDState {}

class GetSponsorshipTaskByIDSuccessState extends GetSponsorshipTaskByIDState {}

class GetSponsorshipTaskByIDErrorState extends GetSponsorshipTaskByIDState {
  final String error;

  GetSponsorshipTaskByIDErrorState(this.error);
}
