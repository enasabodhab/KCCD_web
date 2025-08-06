


import '../../models/CreateFamilySponsorshipRequest_model.dart';

abstract class CreateFamilySponsorshipRequestState{}
class CreateFamilySponsorshipRequestInitialState extends CreateFamilySponsorshipRequestState{}

class CreateFamilySponsorshipRequestLodingState extends CreateFamilySponsorshipRequestState{}

class CreateFamilySponsorshipRequestSuccessState extends CreateFamilySponsorshipRequestState{
  final CreateFamilySponsorshipRequestModel createFamilySponsorshipRequestModel;
  CreateFamilySponsorshipRequestSuccessState(this.createFamilySponsorshipRequestModel);
}

class CreateFamilySponsorshipRequestErrorState extends CreateFamilySponsorshipRequestState{

  final String error;

  CreateFamilySponsorshipRequestErrorState(this.error);
}

