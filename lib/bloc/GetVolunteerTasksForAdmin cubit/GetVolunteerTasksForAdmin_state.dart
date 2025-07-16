abstract class GetVolunteerTasksForAdminState{}
class GetVolunteerTasksForAdminInitialState extends GetVolunteerTasksForAdminState {}

class GetVolunteerTasksForAdminLoadingState extends GetVolunteerTasksForAdminState {}

class GetVolunteerTasksForAdminSuccessState extends GetVolunteerTasksForAdminState {}

class GetVolunteerTasksForAdminErrorState extends GetVolunteerTasksForAdminState {
  final String error;

  GetVolunteerTasksForAdminErrorState(this.error);
}
