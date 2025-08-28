abstract class UpdateCouponState{}
class UpdateCouponInitialState extends UpdateCouponState {}

class UpdateCouponLoadingState extends UpdateCouponState {}

class UpdateCouponSuccessState extends UpdateCouponState {}

class UpdateCouponErrorState extends UpdateCouponState{
  final String error;

  UpdateCouponErrorState(this.error);
}
