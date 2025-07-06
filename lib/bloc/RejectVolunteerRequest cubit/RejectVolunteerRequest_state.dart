


import '../../models/RejectVolunteerRequest_model.dart';

abstract class RejectVolunteerRequestState{}
class RejectVolunteerRequestInitialState extends RejectVolunteerRequestState{}

class RejectVolunteerRequestLodingState extends RejectVolunteerRequestState{}

class RejectVolunteerRequestSuccessState extends RejectVolunteerRequestState{
  final RejectVolunteerRequestModel rejectVolunteerRequestModel;
  RejectVolunteerRequestSuccessState(this.rejectVolunteerRequestModel);
}

class RejectVolunteerRequestErrorState extends RejectVolunteerRequestState{

  final String error;

  RejectVolunteerRequestErrorState(this.error);
}

