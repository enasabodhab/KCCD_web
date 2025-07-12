class DeleteVolunteerPermanentlyModel {
  late String message;

  DeleteVolunteerPermanentlyModel({required this.message});

  DeleteVolunteerPermanentlyModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
