abstract class showSubscribeUsersInLibraryState{}
class showSubscribeUsersInLibraryInitialState extends showSubscribeUsersInLibraryState {}

class showSubscribeUsersInLibraryLoadingState extends showSubscribeUsersInLibraryState {}

class showSubscribeUsersInLibrarySuccessState extends showSubscribeUsersInLibraryState {}

class showSubscribeUsersInLibraryErrorState extends showSubscribeUsersInLibraryState {
  final String error;

  showSubscribeUsersInLibraryErrorState(this.error);
}
