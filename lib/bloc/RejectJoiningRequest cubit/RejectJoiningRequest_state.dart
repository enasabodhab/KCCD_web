import '../../models/RejectJoiningRequest_model.dart';

abstract class RejectJoiningRequestState{}
class RejectJoiningRequestInitialState extends RejectJoiningRequestState{}

class RejectJoiningRequestLodingState extends RejectJoiningRequestState{}

class RejectJoiningRequestSuccessState extends RejectJoiningRequestState{
  final RejectJoiningRequestModel rejectJoiningRequestModel;

  RejectJoiningRequestSuccessState(this.rejectJoiningRequestModel);
}

class RejectJoiningRequestErrorState extends RejectJoiningRequestState{

  final String error;

  RejectJoiningRequestErrorState(this.error);
}

