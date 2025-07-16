abstract class AllAdminsState{}
class AllAdminsInitialState extends AllAdminsState {}

class AllAdminsLoadingState extends AllAdminsState {}

class AllAdminsSuccessState extends AllAdminsState {}

class AllAdminsErrorState extends AllAdminsState {
  final String error;

  AllAdminsErrorState(this.error);
}
