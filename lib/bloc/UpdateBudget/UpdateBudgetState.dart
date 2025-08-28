// cubit/update_budget_state.dart

import '../../models/UpdateBudgetModel.dart';

abstract class UpdateBudgetState {}

class UpdateBudgetInitialState extends UpdateBudgetState {}

class UpdateBudgetLoadingState extends UpdateBudgetState {}

class UpdateBudgetSuccessState extends UpdateBudgetState {
  final UpdateBudgetModel updateBudgetModel;
  UpdateBudgetSuccessState(this.updateBudgetModel);
}

class UpdateBudgetErrorState extends UpdateBudgetState {
  final String error;
  UpdateBudgetErrorState(this.error);
}