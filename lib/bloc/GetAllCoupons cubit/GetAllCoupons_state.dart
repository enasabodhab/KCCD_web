abstract class GetAllCouponsState{}
class GetAllCouponsInitialState extends GetAllCouponsState {}

class GetAllCouponsLoadingState extends GetAllCouponsState {}

class GetAllCouponsSuccessState extends GetAllCouponsState {}

class GetAllCouponsErrorState extends GetAllCouponsState {
  final String error;

  GetAllCouponsErrorState(this.error);
}
