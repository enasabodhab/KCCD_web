abstract class GetProgrambyIDState{}
class GetProgrambyIDInitialState extends GetProgrambyIDState {}

class GetProgrambyIDLoadingState extends GetProgrambyIDState {}

class GetProgrambyIDSuccessState extends GetProgrambyIDState {}

class GetProgrambyIDErrorState extends GetProgrambyIDState {
  final String error;

  GetProgrambyIDErrorState(this.error);
}
