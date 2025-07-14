class DeleteTaskModel {
  late String message;

  DeleteTaskModel({required this.message});

  DeleteTaskModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
