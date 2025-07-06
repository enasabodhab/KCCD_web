

import '../../models/UpdateAdminInformation_model.dart';

abstract class UpdateAdminInformationState{}
class UpdateAdminInformationInitialState extends UpdateAdminInformationState{}

class UpdateAdminInformationLodingState extends UpdateAdminInformationState{}

class UpdateAdminInformationSuccessState extends UpdateAdminInformationState{
  final UpdateAdminInformationModel updateAdminInformationModel;
  UpdateAdminInformationSuccessState(this.updateAdminInformationModel);
}

class UpdateAdminInformationErrorState extends UpdateAdminInformationState{

  final String error;

  UpdateAdminInformationErrorState(this.error);
}

