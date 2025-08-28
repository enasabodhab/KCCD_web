class borrowingsReturnModel {
  final String status;
  final String message;

  borrowingsReturnModel({
    required this.status,
    required this.message,
  });

  factory borrowingsReturnModel.fromJson(Map<String, dynamic> json) {
    return borrowingsReturnModel(
      status: json['status'] as String? ?? '',
      message: json['message'] as String? ?? '',
    );
  }
}
