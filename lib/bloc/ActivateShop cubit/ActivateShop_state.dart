abstract class ActivateShopState{}
class ActivateShopInitialState extends ActivateShopState {}

class ActivateShopLoadingState extends ActivateShopState {}

class ActivateShopSuccessState extends ActivateShopState {}

class ActivateShopErrorState extends ActivateShopState{
  final String error;

  ActivateShopErrorState(this.error);
}
