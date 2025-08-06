// lib/modules/families/cubit/get_all_families_state.dart

abstract class GetAllFamiliesStates {}

class GetAllFamiliesInitialState extends GetAllFamiliesStates {}

class GetAllFamiliesLoadingState extends GetAllFamiliesStates {}

class GetAllFamiliesSuccessState extends GetAllFamiliesStates {}

class GetAllFamiliesErrorState extends GetAllFamiliesStates {
  final String error;

  GetAllFamiliesErrorState(this.error);
}
