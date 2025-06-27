class AddAdminModel {
  late String message;
  CreatedUser? user;

  AddAdminModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];

    if (json['user'] != null) {
      user = CreatedUser.fromJson(json['user']);
    }


  }
}

class CreatedUser {
  late int id;
  late String FullName;
  late String email;
  late Program program;

  CreatedUser.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    FullName = json['FullName'];
    email = json['email'];
    program =Program.fromJson(json['program']);
  }
}
class Program {
  late int id;
  late String ProgramName;

  Program.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    ProgramName = json['ProgramName'];
  }
}
