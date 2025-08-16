import '../../models/ShowAllBooksModel.dart';

abstract class ShowAllBooksState {
  const ShowAllBooksState();
}

class ShowAllBooksInitialState extends ShowAllBooksState {
  const ShowAllBooksInitialState();
}

class ShowAllBooksLoadingState extends ShowAllBooksState {
  const ShowAllBooksLoadingState();
}

class ShowAllBooksSuccessState extends ShowAllBooksState {
  final ShowAllBooksModel booksModel;
  const ShowAllBooksSuccessState(this.booksModel);
}

class ShowAllBooksErrorState extends ShowAllBooksState {
  final String error;
  const ShowAllBooksErrorState(this.error);
}

class ShowAllBooksFilteredState extends ShowAllBooksState {
  final List<BookData> filteredBooks;
  const ShowAllBooksFilteredState(this.filteredBooks);
}