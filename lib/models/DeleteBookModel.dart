class DeleteBookModel {
  final String message;

  DeleteBookModel({required this.message});

  factory DeleteBookModel.fromJson(Map<String, dynamic> json) {
    return DeleteBookModel(
      message: json['message'] ?? '',
    );
  }
}
