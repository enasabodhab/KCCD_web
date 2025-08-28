abstract class GetShopByIDState{}
class GetShopByIDInitialState extends GetShopByIDState {}

class GetShopByIDLoadingState extends GetShopByIDState {}

class GetShopByIDSuccessState extends GetShopByIDState {}

class GetShopByIDErrorState extends GetShopByIDState{
  final String error;

  GetShopByIDErrorState(this.error);
}
