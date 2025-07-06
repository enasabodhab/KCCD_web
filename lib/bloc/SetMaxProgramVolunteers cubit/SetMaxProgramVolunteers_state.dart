

import '../../models/SetMaxProgramVolunteers_model.dart';

abstract class SetMaxProgramVolunteersState{}
class SetMaxProgramVolunteersInitialState extends SetMaxProgramVolunteersState{}

class SetMaxProgramVolunteersLodingState extends SetMaxProgramVolunteersState{}

class SetMaxProgramVolunteersSuccessState extends SetMaxProgramVolunteersState{
  final SetMaxVolunteersModel setMaxVolunteersModel;
  SetMaxProgramVolunteersSuccessState(this.setMaxVolunteersModel);
}

class SetMaxProgramVolunteersErrorState extends SetMaxProgramVolunteersState{

  final String error;

  SetMaxProgramVolunteersErrorState(this.error);
}

