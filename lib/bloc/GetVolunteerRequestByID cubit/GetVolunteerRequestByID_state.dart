abstract class GetVolunteerRequestByIDStates{}
class GetVolunteerRequestByIDInitialState extends GetVolunteerRequestByIDStates {}

class GetVolunteerRequestByIDLoadingState extends GetVolunteerRequestByIDStates {}

class GetVolunteerRequestByIDSuccessState extends GetVolunteerRequestByIDStates {}

class GetVolunteerRequestByIDErrorState extends GetVolunteerRequestByIDStates {
  final String error;

  GetVolunteerRequestByIDErrorState(this.error);
}
