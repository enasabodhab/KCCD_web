class showSubscribeUsersInLibraryModel {
  late bool status;
  late String message;
  late List<SubscriptionModel> subscriptions;

  showSubscribeUsersInLibraryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] ?? false;
    message = json['message'] ?? '';
    subscriptions = [];
    for (var element in json['data'] ?? []) {
      subscriptions.add(SubscriptionModel.fromJson(element));
    }
  }
}

class SubscriptionModel {
  late String userName;
  late String roleName;
  late int user_id;

  late String subscriptionDate;
  late String subscriptionEnd;

  SubscriptionModel.fromJson(Map<String, dynamic> json) {
    userName = json['user_name'] ?? '';
    roleName = json['role_name'] ?? '';
    user_id = json['user_id'] ?? 0;

    subscriptionDate = json['subscription_date'] ?? '';
    subscriptionEnd = json['subscription_end'] ?? '';
  }
}
