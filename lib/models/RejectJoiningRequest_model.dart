class RejectJoiningRequestModel {
  late String message;

  RejectJoiningRequestModel({required this.message});

  RejectJoiningRequestModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
