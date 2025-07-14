


import '../../models/CreateTask_model.dart';

abstract class CreateTaskState{}
class CreateTaskInitialState extends CreateTaskState{}

class CreateTaskLodingState extends CreateTaskState{}

class CreateTaskSuccessState extends CreateTaskState{
  final CreateTaskModel createTaskModel;
  CreateTaskSuccessState(this.createTaskModel);
}

class CreateTaskErrorState extends CreateTaskState{

  final String error;

  CreateTaskErrorState(this.error);
}

