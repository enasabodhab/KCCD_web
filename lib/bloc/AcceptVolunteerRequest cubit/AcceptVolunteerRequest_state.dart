// // abstract class AcceptVolunteerRequestState {}
// //
// // class AcceptVolunteerRequestInitialState extends AcceptVolunteerRequestState {}
// //
// // class AcceptVolunteerRequestLoadingState extends AcceptVolunteerRequestState {}
// //
// // class AcceptVolunteerRequestSuccessState extends AcceptVolunteerRequestState {
// //   final String message;
// //   AcceptVolunteerRequestSuccessState(this.message);
// // }
// //
// //
// // class AcceptVolunteerRequestConflictState extends AcceptVolunteerRequestState {
// //   final String message;
// //   final String note;
// //   final List<String> fullPrograms;
// //   final List<int> lastSentProgramIds;
// //   AcceptVolunteerRequestConflictState({
// //     required this.message,
// //     required this.note,
// //     required this.fullPrograms,
// //     required this.lastSentProgramIds,
// //   });
// // }
// //
// // class AcceptVolunteerRequestErrorState extends AcceptVolunteerRequestState {
// //   final String error;
// //   AcceptVolunteerRequestErrorState(this.error);
// // }
// abstract class AcceptVolunteerRequestState {}
//
// class AcceptVolunteerRequestInitialState extends AcceptVolunteerRequestState {}
//
// class AcceptVolunteerRequestLoadingState extends AcceptVolunteerRequestState {}
//
// class AcceptVolunteerRequestSuccessState extends AcceptVolunteerRequestState {
//   final String message;
//   AcceptVolunteerRequestSuccessState({required this.message});
// }
//
// class AcceptVolunteerRequestSomeProgramsFullState extends AcceptVolunteerRequestState {
//   final String message;
//   final List<String> fullPrograms;
//   final String note;
//
//   AcceptVolunteerRequestSomeProgramsFullState({
//     required this.message,
//     required this.fullPrograms,
//     required this.note,
//   });
// }
//
// class AcceptVolunteerRequestForceRejectedState extends AcceptVolunteerRequestState {
//   final String message;
//   final String note;
//
//   AcceptVolunteerRequestForceRejectedState({
//     required this.message,
//     required this.note,
//   });
// }
//
// class AcceptVolunteerRequestErrorState extends AcceptVolunteerRequestState {
//   final String error;
//   AcceptVolunteerRequestErrorState({required this.error});
// }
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
