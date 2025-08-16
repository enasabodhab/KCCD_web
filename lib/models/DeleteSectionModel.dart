class DeleteSectionModel {
  final bool status;
  final String message;

  DeleteSectionModel({
    required this.status,
    required this.message,
  });

  factory DeleteSectionModel.fromJson(Map<String, dynamic> json) {
    return DeleteSectionModel(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? '',
    );
  }
}
