

import '../../models/SetMaxProgramVolunteers_model.dart';
import '../../models/borrowings_return_model.dart';

abstract class borrowingsReturnState{}
class borrowingsReturnInitialState extends borrowingsReturnState{}

class borrowingsReturnLodingState extends borrowingsReturnState{}

class borrowingsReturnSuccessState extends borrowingsReturnState{
  final borrowingsReturnModel BorrowingsReturnModel;
  borrowingsReturnSuccessState(this.BorrowingsReturnModel);
}

class borrowingsReturnErrorState extends borrowingsReturnState{

  final String error;

  borrowingsReturnErrorState(this.error);
}

