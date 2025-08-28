abstract class GetBorrowedBookState{}
class GetBorrowedBookInitialState extends GetBorrowedBookState {}

class GetBorrowedBookLoadingState extends GetBorrowedBookState {}

class GetBorrowedBookSuccessState extends GetBorrowedBookState {}

class GetBorrowedBookErrorState extends GetBorrowedBookState {
  final String error;

  GetBorrowedBookErrorState(this.error);
}
