
import '../../models/SetKCCDProgramWorkTimes_model.dart';

abstract class SetKCCDProgramWorkTimesState{}
class SetKCCDProgramWorkTimesInitialState extends SetKCCDProgramWorkTimesState{}

class SetKCCDProgramWorkTimesLodingState extends SetKCCDProgramWorkTimesState{}

class SetKCCDProgramWorkTimesSuccessState extends SetKCCDProgramWorkTimesState{
  final SetKCCDProgramWorkTimesModel setKCCDProgramWorkTimesModel;
  SetKCCDProgramWorkTimesSuccessState(this.setKCCDProgramWorkTimesModel);
}

class SetKCCDProgramWorkTimesErrorState extends SetKCCDProgramWorkTimesState{

  final String error;
  SetKCCDProgramWorkTimesErrorState(this.error);
}

