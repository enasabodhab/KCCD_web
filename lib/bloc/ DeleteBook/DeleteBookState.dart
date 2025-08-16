import '../../models/DeleteBookModel.dart';

abstract class DeleteBookState {}

class DeleteBookInitialState extends DeleteBookState {}

class DeleteBookLoadingState extends DeleteBookState {}

class DeleteBookSuccessState extends DeleteBookState {
  final DeleteBookModel deleteBookModel;

  DeleteBookSuccessState(this.deleteBookModel);
}

class DeleteBookErrorState extends DeleteBookState {
  final String error;

  DeleteBookErrorState(this.error);
}
