abstract class UpdateShopState{}
class UpdateShopInitialState extends UpdateShopState {}

class UpdateShopLoadingState extends UpdateShopState {}

class UpdateShopSuccessState extends UpdateShopState {}

class UpdateShopErrorState extends UpdateShopState{
  final String error;

  UpdateShopErrorState(this.error);
}
