class DeleteAdminModel {
  late String message;
  DeletedUser? deletedUser;

  DeleteAdminModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['deleted_user'] != null) {
      deletedUser = DeletedUser.fromJson(json['deleted_user']);
    }
  }
}

class DeletedUser {
  late int id;
  late String fullName;
  late String email;
  late String programName;

  DeletedUser.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['FullName'];
    email = json['email'];
    programName = json['ProgramName'];
  }
}
