class LoginModel {
  late String message;
  late User user;
  late String token;
  late String token_type;
  late Role role;

  LoginModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = (json['user'] != null ? User.fromJson(json['user']): null)!;
    token = json['token'];
    token_type = json['token_type'];
    role = (json['role'] != null ? Role.fromJson(json['role']): null)!;
  }
}
class User {
  late int id;
  late int KCCDProgramID;
  late String FullName;
  late String PhoneNumber;
  late String email;
  late  String email_verified_at;
  late String created_at;
  late String updated_at;

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    KCCDProgramID = json['KCCDProgramID']?? 0;
    FullName = json['FullName'];
    PhoneNumber = json['PhoneNumber']?? '';
    email = json['email'];
    email_verified_at = json['email_verified_at']?? '';
    created_at = json['created_at'];
    updated_at = json['updated_at'];
  }
}
class Role {
  late int RoleID;
  late String RoleName;

  Role.fromJson(Map<String, dynamic> json) {
    RoleID = json['RoleID'];
    RoleName = json['RoleName'];
  }
}
