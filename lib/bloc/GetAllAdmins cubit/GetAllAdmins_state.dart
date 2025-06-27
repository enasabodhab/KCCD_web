abstract class AllAdminsStates{}
class AllAdminsInitialState extends AllAdminsStates {}

class AllAdminsLoadingState extends AllAdminsStates {}

class AllAdminsSuccessState extends AllAdminsStates {}

class AllAdminsErrorState extends AllAdminsStates {
  final String error;

  AllAdminsErrorState(this.error);
}
