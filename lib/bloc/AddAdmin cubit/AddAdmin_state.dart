
import '../../models/AddAdmin_model.dart';

abstract class AddAdminState{}
class AddAdminInitialState extends AddAdminState{}

class AddAdminLodingState extends AddAdminState{}

class AddAdminSuccessState extends AddAdminState{
  final AddAdminModel addAdminModel;
  AddAdminSuccessState(this.addAdminModel);
}

class AddAdminErrorState extends AddAdminState{

  final String error;

  AddAdminErrorState(this.error);
}

