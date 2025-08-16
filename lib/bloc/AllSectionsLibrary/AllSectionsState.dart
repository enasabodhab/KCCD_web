abstract class AllSectionsState {}

class AllSectionsInitialState extends AllSectionsState {}

class AllSectionsLoadingState extends AllSectionsState {}

class AllSectionsSuccessState extends AllSectionsState {}

class AllSectionsErrorState extends AllSectionsState {
  final String error;
  AllSectionsErrorState(this.error);
}
