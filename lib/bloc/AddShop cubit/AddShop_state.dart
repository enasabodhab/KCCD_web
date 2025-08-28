abstract class AddShopState {}

class AddShopInitialState extends AddShopState {}

class AddShopLoadingState extends AddShopState {}

class AddShopSuccessState extends AddShopState {}

class AddShopErrorState extends AddShopState {
  final String error;
  AddShopErrorState(this.error);
}
