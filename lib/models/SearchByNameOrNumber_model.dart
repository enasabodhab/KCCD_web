class SearchByNameOrNumberModel {
  late String message;
  List<User>? users;

  SearchByNameOrNumberModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    if (json['users'] != null) {
      users = List<User>.from(json['users'].map((e) => User.fromJson(e)));
    }
  }
}

class User {
  late int id;
  int? KCCDProgramID;
  late String FirstName;
  late String FatherName;
  late String LastName;
  late String PhoneNumber;
  String? email;
  String? emailVerifiedAt;
  late String createdAt;
  late String updatedAt;

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    KCCDProgramID = json['KCCDProgramID'];
    FirstName = json['FirstName']?? '';
    FatherName = json['FatherName']?? '';
    LastName = json['LastName']?? '';
    PhoneNumber = json['PhoneNumber'] ?? '';
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }
}
