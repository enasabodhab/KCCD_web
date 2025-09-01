import '../../screens/Sponsorship Admin/CreateSchoolBagModel.dart';

abstract class CreateSchoolBagState {}

class CreateSchoolBagInitialState extends CreateSchoolBagState {}

class CreateSchoolBagLoadingState extends CreateSchoolBagState {}

class CreateSchoolBagSuccessState extends CreateSchoolBagState {
  final CreateSchoolBagModel createSchoolBagModel;
  CreateSchoolBagSuccessState(this.createSchoolBagModel);
}

class CreateSchoolBagErrorState extends CreateSchoolBagState {
  final String error;
  CreateSchoolBagErrorState(this.error);
}