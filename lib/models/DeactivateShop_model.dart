class DeactivateShopModel {
  final String status;
  final String message;

  DeactivateShopModel({
    required this.status,
    required this.message,
  });

  factory DeactivateShopModel.fromJson(Map<String, dynamic> json) {
    return DeactivateShopModel(
      status: json['Status'] as String? ?? '',
      message: json['message'] as String? ?? '',
    );
  }
}
