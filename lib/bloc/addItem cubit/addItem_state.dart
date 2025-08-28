abstract class addItemState {}

class addItemInitialState extends addItemState {}

class addItemLoadingState extends addItemState {}

class addItemSuccessState extends addItemState {}

class addItemErrorState extends addItemState {
  final String error;
  addItemErrorState(this.error);
}
