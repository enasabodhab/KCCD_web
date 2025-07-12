




import '../../models/DeleteVolunteerPermanently_model.dart';

abstract class DeleteVolunteerPermanentlyState{}
class DeleteVolunteerPermanentlyInitialState extends DeleteVolunteerPermanentlyState{}

class DeleteVolunteerPermanentlyLodingState extends DeleteVolunteerPermanentlyState{}

class DeleteVolunteerPermanentlySuccessState extends DeleteVolunteerPermanentlyState{
  final DeleteVolunteerPermanentlyModel deleteVolunteerPermanentlyModel;
  DeleteVolunteerPermanentlySuccessState(this.deleteVolunteerPermanentlyModel);
}

class DeleteVolunteerPermanentlyErrorState extends DeleteVolunteerPermanentlyState{

  final String error;

  DeleteVolunteerPermanentlyErrorState(this.error);
}

