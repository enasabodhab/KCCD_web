class RejectVolunteerRequestModel {
  late String message;

  RejectVolunteerRequestModel({required this.message});

  RejectVolunteerRequestModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
