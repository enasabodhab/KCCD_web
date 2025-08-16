class deleteRequestSubscriptionModel {
  late String message;

  deleteRequestSubscriptionModel({required this.message});

  deleteRequestSubscriptionModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
