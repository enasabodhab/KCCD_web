class cancelSubscribeForUserModel {
  late String message;

  cancelSubscribeForUserModel({required this.message});

  cancelSubscribeForUserModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
