// models/update_budget_model.dart

class UpdateBudgetModel {
  late String message;
  late BudgetData budget;

  UpdateBudgetModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    budget = BudgetData.fromJson(json['budget']);
  }
}

class BudgetData {
  late int id;
  late int KCCDProgramID;
  late int budget;
  late String externalBudget;
  late String stationeryBudget;
  late String couponBudget;
  late String otherBudget;
  late String created_at;
  late String updated_at;
  late Program program;

  BudgetData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    KCCDProgramID = json['KCCDProgramID'];
    budget = json['budget'];
    externalBudget = json['externalBudget'];
    stationeryBudget = json['stationeryBudget'];
    couponBudget = json['couponBudget'];
    otherBudget = json['otherBudget'];
    created_at = json['created_at'];
    updated_at = json['updated_at'];
    program = Program.fromJson(json['program']);
  }
}

class Program {
  late int id;
  late String ProgramName;
  late String ProgramDescription;
  late int MaxVolunteers;
  late int ActualVolunteers;
  late String created_at;
  late String updated_at;

  Program.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    ProgramName = json['ProgramName'];
    ProgramDescription = json['ProgramDescription'];
    MaxVolunteers = json['MaxVolunteers'];
    ActualVolunteers = json['ActualVolunteers'];
    created_at = json['created_at'];
    updated_at = json['updated_at'];
  }
}