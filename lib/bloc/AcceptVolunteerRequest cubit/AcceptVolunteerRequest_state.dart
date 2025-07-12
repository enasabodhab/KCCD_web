abstract class AcceptVolunteerRequestState {}

class AcceptVolunteerRequestInitialState extends AcceptVolunteerRequestState {}

class AcceptVolunteerRequestLoadingState extends AcceptVolunteerRequestState {}

class AcceptVolunteerRequestSuccessState extends AcceptVolunteerRequestState {
  final String message;

  AcceptVolunteerRequestSuccessState(this.message);
}

class AcceptVolunteerRequestSomeProgramsFullState extends AcceptVolunteerRequestState {
  final String message;
  final List<String> fullPrograms;
  final String note;

  AcceptVolunteerRequestSomeProgramsFullState({
    required this.message,
    required this.fullPrograms,
    required this.note,
  });
}

class AcceptVolunteerRequestForceRejectedState extends AcceptVolunteerRequestState {
  final String message;
  final String? note;

  AcceptVolunteerRequestForceRejectedState({
    required this.message,
     this.note,
  });
}

class AcceptVolunteerRequestErrorState extends AcceptVolunteerRequestState {
  final String error;

  AcceptVolunteerRequestErrorState(this.error);
}
