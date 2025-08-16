abstract class ActivateDetectionState {}

class ActivateDetectionInitialState extends ActivateDetectionState {}

class ActivateDetectionLoadingState extends ActivateDetectionState {}

class ActivateDetectionSuccessState extends ActivateDetectionState {}

class ActivateDetectionErrorState extends ActivateDetectionState {
  final String error;
  ActivateDetectionErrorState(this.error);
}
