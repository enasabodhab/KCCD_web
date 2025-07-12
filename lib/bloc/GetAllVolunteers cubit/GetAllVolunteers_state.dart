abstract class GetAllVolunteersStates{}
class GetAllVolunteersInitialState extends GetAllVolunteersStates {}

class GetAllVolunteersLoadingState extends GetAllVolunteersStates {}

class GetAllVolunteersSuccessState extends GetAllVolunteersStates {}

class GetAllVolunteersErrorState extends GetAllVolunteersStates {
  final String error;

  GetAllVolunteersErrorState(this.error);
}
