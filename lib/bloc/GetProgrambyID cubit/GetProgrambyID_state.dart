abstract class GetProgrambyIDStates{}
class GetProgrambyIDInitialState extends GetProgrambyIDStates {}

class GetProgrambyIDLoadingState extends GetProgrambyIDStates {}

class GetProgrambyIDSuccessState extends GetProgrambyIDStates {}

class GetProgrambyIDErrorState extends GetProgrambyIDStates {
  final String error;

  GetProgrambyIDErrorState(this.error);
}
