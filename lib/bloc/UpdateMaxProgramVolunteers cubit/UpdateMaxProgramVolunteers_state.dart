


import '../../models/UpdateMaxProgramVolunteers_model.dart';

abstract class UpdateMaxProgramVolunteersState{}
class UpdateMaxProgramVolunteersInitialState extends UpdateMaxProgramVolunteersState{}

class UpdateMaxProgramVolunteersLodingState extends UpdateMaxProgramVolunteersState{}

class UpdateMaxProgramVolunteersSuccessState extends UpdateMaxProgramVolunteersState{
  final UpdateMaxProgramVolunteersModel updateMaxProgramVolunteersModel;
  UpdateMaxProgramVolunteersSuccessState(this.updateMaxProgramVolunteersModel);
}

class UpdateMaxProgramVolunteersErrorState extends UpdateMaxProgramVolunteersState{

  final String error;

  UpdateMaxProgramVolunteersErrorState(this.error);
}

