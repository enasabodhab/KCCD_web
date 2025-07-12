



import '../../models/AddVolunteerToProgram_model.dart';

abstract class AddVolunteerToProgramState{}
class AddVolunteerToProgramInitialState extends AddVolunteerToProgramState{}

class AddVolunteerToProgramLodingState extends AddVolunteerToProgramState{}

class AddVolunteerToProgramSuccessState extends AddVolunteerToProgramState{
  final AddVolunteerToProgramModel addVolunteerToProgramModel;
  AddVolunteerToProgramSuccessState(this.addVolunteerToProgramModel);
}

class AddVolunteerToProgramErrorState extends AddVolunteerToProgramState{

  final String error;

  AddVolunteerToProgramErrorState(this.error);
}

