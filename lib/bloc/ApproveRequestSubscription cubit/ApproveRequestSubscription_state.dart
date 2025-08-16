abstract class ApproveRequestSubscriptionState{}
class ApproveRequestSubscriptionInitialState extends ApproveRequestSubscriptionState {}

class ApproveRequestSubscriptionLoadingState extends ApproveRequestSubscriptionState {}

class ApproveRequestSubscriptionSuccessState extends ApproveRequestSubscriptionState {}

class ApproveRequestSubscriptionErrorState extends ApproveRequestSubscriptionState{
  final String error;

  ApproveRequestSubscriptionErrorState(this.error);
}
