abstract class SearchByNameOrNumberState{}
class SearchByNameOrNumberInitialState extends SearchByNameOrNumberState {}

class SearchByNameOrNumberLoadingState extends SearchByNameOrNumberState {}

class SearchByNameOrNumberSuccessState extends SearchByNameOrNumberState {}

class SearchByNameOrNumberErrorState extends SearchByNameOrNumberState {
  final String error;

  SearchByNameOrNumberErrorState(this.error);
}
