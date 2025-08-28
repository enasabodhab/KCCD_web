abstract class GetBorrowedBooksReportState{}
class GetBorrowedBooksReportInitialState extends GetBorrowedBooksReportState {}

class GetBorrowedBooksReportLoadingState extends GetBorrowedBooksReportState {}

class GetBorrowedBooksReportSuccessState extends GetBorrowedBooksReportState {}

class GetBorrowedBooksReportErrorState extends GetBorrowedBooksReportState {
  final String error;

  GetBorrowedBooksReportErrorState(this.error);
}
