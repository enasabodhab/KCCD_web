abstract class GetAllVolunteerRequestsStates{}
class GetAllVolunteerRequestsInitialState extends GetAllVolunteerRequestsStates {}

class GetAllVolunteerRequestsLoadingState extends GetAllVolunteerRequestsStates {}

class GetAllVolunteerRequestsSuccessState extends GetAllVolunteerRequestsStates {}

class GetAllVolunteerRequestsErrorState extends GetAllVolunteerRequestsStates {
  final String error;

  GetAllVolunteerRequestsErrorState(this.error);
}
