
import '../../models/DeleteTask_model.dart';

abstract class DeleteTaskState{}
class DeleteTaskInitialState extends DeleteTaskState{}

class DeleteTaskLodingState extends DeleteTaskState{}

class DeleteTaskSuccessState extends DeleteTaskState{
  final DeleteTaskModel deleteTaskModel;
  DeleteTaskSuccessState(this.deleteTaskModel);
}

class DeleteTaskErrorState extends DeleteTaskState{

  final String error;

  DeleteTaskErrorState(this.error);
}

