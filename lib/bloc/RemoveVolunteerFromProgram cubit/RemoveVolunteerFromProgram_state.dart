



import '../../models/RemoveVolunteerFromProgram_model.dart';

abstract class RemoveVolunteerFromProgramState{}
class RemoveVolunteerFromProgramInitialState extends RemoveVolunteerFromProgramState{}

class RemoveVolunteerFromProgramLodingState extends RemoveVolunteerFromProgramState{}

class RemoveVolunteerFromProgramSuccessState extends RemoveVolunteerFromProgramState{
  final RemoveVolunteerFromProgramModel removeVolunteerFromProgramModel;
  RemoveVolunteerFromProgramSuccessState(this.removeVolunteerFromProgramModel);
}

class RemoveVolunteerFromProgramErrorState extends RemoveVolunteerFromProgramState{

  final String error;

  RemoveVolunteerFromProgramErrorState(this.error);
}

