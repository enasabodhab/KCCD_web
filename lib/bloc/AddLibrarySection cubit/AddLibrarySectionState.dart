
import '../../models/AddLibrarySectionModel.dart';

abstract class AddSectionState {}

class AddSectionInitialState extends AddSectionState {}

class AddSectionLoadingState extends AddSectionState {}

class AddSectionSuccessState extends AddSectionState {
  final AddSectionModel addSectionModel;
  AddSectionSuccessState(this.addSectionModel);
}

class AddSectionErrorState extends AddSectionState {
  final String error;
  AddSectionErrorState(this.error);
}
