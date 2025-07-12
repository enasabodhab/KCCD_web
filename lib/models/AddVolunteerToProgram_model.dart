class AddVolunteerToProgramModel {
  late String message;

  AddVolunteerToProgramModel({required this.message});

  AddVolunteerToProgramModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
