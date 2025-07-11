abstract class ClearKCCDProgramWorkTimesState{}
class ClearKCCDProgramWorkTimesInitialState extends ClearKCCDProgramWorkTimesState {}

class ClearKCCDProgramWorkTimesLoadingState extends ClearKCCDProgramWorkTimesState {}

class ClearKCCDProgramWorkTimesSuccessState extends ClearKCCDProgramWorkTimesState {}

class ClearKCCDProgramWorkTimesErrorState extends ClearKCCDProgramWorkTimesState{
  final String error;

  ClearKCCDProgramWorkTimesErrorState(this.error);
}
