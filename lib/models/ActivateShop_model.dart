class ActivateShopModel {
  final String status;
  final String message;

  ActivateShopModel({
    required this.status,
    required this.message,
  });

  factory ActivateShopModel.fromJson(Map<String, dynamic> json) {
    return ActivateShopModel(
      status: json['Status'] as String? ?? '',
      message: json['message'] as String? ?? '',
    );
  }
}
