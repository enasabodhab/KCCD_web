abstract class getStationeryItemsState{}
class getStationeryItemsInitialState extends getStationeryItemsState {}

class getStationeryItemsLoadingState extends getStationeryItemsState {}

class getStationeryItemsSuccessState extends getStationeryItemsState {}

class getStationeryItemsErrorState extends getStationeryItemsState{
  final String error;

  getStationeryItemsErrorState(this.error);
}
