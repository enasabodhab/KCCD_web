abstract class updateItemQuantityState {}

class updateItemQuantityInitialState extends updateItemQuantityState {}

class updateItemQuantityLoadingState extends updateItemQuantityState {}

class updateItemQuantitySuccessState extends updateItemQuantityState {}

class updateItemQuantityErrorState extends updateItemQuantityState {
  final String error;
  updateItemQuantityErrorState(this.error);
}
