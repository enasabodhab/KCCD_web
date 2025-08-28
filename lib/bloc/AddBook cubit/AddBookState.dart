// import '../../models/AddBookModel.dart';
//
// abstract class AddBookState {}
//
// class AddBookInitialState extends AddBookState {}
//
// class AddBookLoadingState extends AddBookState {}
//
// class AddBookSuccessState extends AddBookState {
//   final AddBookModel addBookModel;
//   AddBookSuccessState(this.addBookModel);
// }
//
// class AddBookErrorState extends AddBookState {
//   final String error;
//   AddBookErrorState(this.error);
// }


import '../../models/AddBookModel.dart';

abstract class AddBookState{}
class AddBookInitialState extends AddBookState{}

class AddBookLoadingState extends AddBookState{}

class AddBookSuccessState extends AddBookState{
  final AddBookModel addBookModel;
  AddBookSuccessState(this.addBookModel);
}

class AddBookErrorState extends AddBookState{

  final String error;
  AddBookErrorState(this.error);
}

