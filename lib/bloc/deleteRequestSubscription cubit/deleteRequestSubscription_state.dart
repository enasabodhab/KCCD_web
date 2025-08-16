abstract class deleteRequestSubscriptionState{}
class deleteRequestSubscriptionInitialState extends deleteRequestSubscriptionState {}

class deleteRequestSubscriptionLoadingState extends deleteRequestSubscriptionState {}

class deleteRequestSubscriptionSuccessState extends deleteRequestSubscriptionState {}

class deleteRequestSubscriptionErrorState extends deleteRequestSubscriptionState{
  final String error;

  deleteRequestSubscriptionErrorState(this.error);
}
