abstract class GetVolunteerByIDStates{}
class GetVolunteerByIDInitialState extends GetVolunteerByIDStates {}

class GetVolunteerByIDLoadingState extends GetVolunteerByIDStates {}

class GetVolunteerByIDSuccessState extends GetVolunteerByIDStates {}

class GetVolunteerByIDErrorState extends GetVolunteerByIDStates {
  final String error;

  GetVolunteerByIDErrorState(this.error);
}
