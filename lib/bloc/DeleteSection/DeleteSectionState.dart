import '../../models/DeleteSectionModel.dart';

abstract class DeleteSectionState {}

class DeleteSectionInitialState extends DeleteSectionState {}

class DeleteSectionLoadingState extends DeleteSectionState {}

class DeleteSectionSuccessState extends DeleteSectionState {
  final DeleteSectionModel deleteSectionModel;

  DeleteSectionSuccessState(this.deleteSectionModel);
}

class DeleteSectionErrorState extends DeleteSectionState {
  final String error;

  DeleteSectionErrorState(this.error);
}
