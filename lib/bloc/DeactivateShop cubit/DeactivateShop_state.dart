abstract class DeactivateShopState{}
class DeactivateShopInitialState extends DeactivateShopState {}

class DeactivateShopLoadingState extends DeactivateShopState {}

class DeactivateShopSuccessState extends DeactivateShopState {}

class DeactivateShopErrorState extends DeactivateShopState{
  final String error;

  DeactivateShopErrorState(this.error);
}
