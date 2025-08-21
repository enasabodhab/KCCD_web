abstract class GetAllVolunteersState{}
class GetAllVolunteersInitialState extends GetAllVolunteersState {}

class GetAllVolunteersLoadingState extends GetAllVolunteersState {}

class GetAllVolunteersSuccessState extends GetAllVolunteersState {}

class GetAllVolunteersErrorState extends GetAllVolunteersState {
  final String error;

  GetAllVolunteersErrorState(this.error);
}
