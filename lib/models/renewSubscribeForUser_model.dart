class renewSubscribeForUserModel {
  late String message;

  renewSubscribeForUserModel({required this.message});

  renewSubscribeForUserModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
