

import '../../models/AssignTaskToVolunteers_model.dart';

abstract class AssignTaskToVolunteersState{}
class AssignTaskToVolunteersInitialState extends AssignTaskToVolunteersState{}

class AssignTaskToVolunteersLodingState extends AssignTaskToVolunteersState{}

class AssignTaskToVolunteersSuccessState extends AssignTaskToVolunteersState{
  final AssignTaskToVolunteersModel assignTaskToVolunteersModel;
  AssignTaskToVolunteersSuccessState(this.assignTaskToVolunteersModel);
}

class AssignTaskToVolunteersErrorState extends AssignTaskToVolunteersState{

  final String error;

  AssignTaskToVolunteersErrorState(this.error);
}

