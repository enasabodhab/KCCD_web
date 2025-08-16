class ApproveRequestSubscriptionModel {
  late String message;

  ApproveRequestSubscriptionModel({required this.message});

  ApproveRequestSubscriptionModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
