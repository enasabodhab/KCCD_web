abstract class GetVolunteerByIDState{}
class GetVolunteerByIDInitialState extends GetVolunteerByIDState {}

class GetVolunteerByIDLoadingState extends GetVolunteerByIDState {}

class GetVolunteerByIDSuccessState extends GetVolunteerByIDState {}

class GetVolunteerByIDErrorState extends GetVolunteerByIDState {
  final String error;

  GetVolunteerByIDErrorState(this.error);
}
