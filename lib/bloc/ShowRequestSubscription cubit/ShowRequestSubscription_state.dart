abstract class ShowRequestSubscriptionState{}
class ShowRequestSubscriptionInitialState extends ShowRequestSubscriptionState {}

class ShowRequestSubscriptionLoadingState extends ShowRequestSubscriptionState {}

class ShowRequestSubscriptionSuccessState extends ShowRequestSubscriptionState {}

class ShowRequestSubscriptionErrorState extends ShowRequestSubscriptionState {
  final String error;

  ShowRequestSubscriptionErrorState(this.error);
}
