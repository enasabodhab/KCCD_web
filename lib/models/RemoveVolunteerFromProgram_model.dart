class RemoveVolunteerFromProgramModel {
  late String message;

  RemoveVolunteerFromProgramModel({required this.message});

  RemoveVolunteerFromProgramModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
