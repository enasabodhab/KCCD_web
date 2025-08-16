import '../../models/SearchBooksModel.dart';

abstract class SearchBooksState {}

class SearchBooksInitialState extends SearchBooksState {}

class SearchBooksLoadingState extends SearchBooksState {}

class SearchBooksSuccessState extends SearchBooksState {
  final SearchBooksModel searchBooksModel;

  SearchBooksSuccessState(this.searchBooksModel);
}

class SearchBooksErrorState extends SearchBooksState {
  final String error;

  SearchBooksErrorState(this.error);
}
