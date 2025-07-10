abstract class DeleteAdminState{}
class DeleteAdminInitialState extends DeleteAdminState {}

class DeleteAdminLoadingState extends DeleteAdminState {}

class DeleteAdminSuccessState extends DeleteAdminState {}

class DeleteAdminErrorState extends DeleteAdminState{
  final String error;

  DeleteAdminErrorState(this.error);
}
