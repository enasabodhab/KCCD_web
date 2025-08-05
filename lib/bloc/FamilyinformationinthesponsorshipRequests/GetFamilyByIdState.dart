
import '../../models/FamilyinformationinthesponsorshipRequestsModel.dart';


abstract class GetFamilyByIdState {}

class GetFamilyByIdInitial extends GetFamilyByIdState {}

class GetFamilyByIdLoading extends GetFamilyByIdState {}

class GetFamilyByIdSuccess extends GetFamilyByIdState {
  final FamilyInformationInTheSponsorshipRequestsModel familyData;
  GetFamilyByIdSuccess(this.familyData);
}

class GetFamilyByIdError extends GetFamilyByIdState {
  final String error;
  GetFamilyByIdError(this.error);
}
