abstract class AddCouponState {}

class AddCouponInitialState extends AddCouponState {}

class AddCouponLoadingState extends AddCouponState {}

class AddCouponSuccessState extends AddCouponState {}

class AddCouponErrorState extends AddCouponState {
  final String error;
  AddCouponErrorState(this.error);
}
