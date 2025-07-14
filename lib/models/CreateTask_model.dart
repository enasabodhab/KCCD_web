class CreateTaskModel {
  late String message;

  CreateTaskModel({required this.message});

  CreateTaskModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
