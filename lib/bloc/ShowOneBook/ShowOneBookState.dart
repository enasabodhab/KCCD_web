import '../../models/ShowOneBookModel.dart';

abstract class ShowOneBookState {}

class ShowOneBookInitialState extends ShowOneBookState {}

class ShowOneBookLoadingState extends ShowOneBookState {}

class ShowOneBookSuccessState extends ShowOneBookState {
  final ShowOneBookModel bookModel;

  ShowOneBookSuccessState(this.bookModel);
}

class ShowOneBookErrorState extends ShowOneBookState {
  final String error;

  ShowOneBookErrorState(this.error);
}
