class AssignTaskToVolunteersModel {
  late String message;

  AssignTaskToVolunteersModel({required this.message});

  AssignTaskToVolunteersModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
