class GetAllRequestsSubscriptionModel {
  late bool status;
  late List<RequestModel> requests;

  GetAllRequestsSubscriptionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] ?? false;
    requests = [];
    for (var element in json['data'] ?? []) {
      requests.add(RequestModel.fromJson(element));
    }
  }
}

class RequestModel {
  late int requestId;
  late String userName;
  late String roleName;
  late String requestedAt;
  late String expiresAt;

  RequestModel.fromJson(Map<String, dynamic> json) {
    requestId = json['request_id'] ?? 0;
    userName = json['user_name'] ?? '';
    roleName = json['role_name'] ?? '';
    requestedAt = json['requested_at'] ?? '';
    expiresAt = json['expires_at'] ?? '';
  }
}
