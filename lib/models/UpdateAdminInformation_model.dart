class UpdateAdminInformationModel {
  late String message;
  late OldData oldData;
  late NewData newData;
  late Changes changes;

  UpdateAdminInformationModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    oldData = OldData.fromJson(json['old_data']);
    newData = NewData.fromJson(json['new_data']);
    changes = Changes.fromJson(json['changes']);
  }
}

class OldData {
  late String FullName;
  late String email;

  OldData.fromJson(Map<String, dynamic> json) {
    FullName = json['FullName'];
    email = json['email'];
  }
}

class NewData {
  late String FullName;
  late String email;

  NewData.fromJson(Map<String, dynamic> json) {
    FullName = json['FullName'];
    email = json['email'];
  }
}

class Changes {
  late bool FullNameChanged;
  late bool emailChanged;
  late bool passwordChanged;

  Changes.fromJson(Map<String, dynamic> json) {
    FullNameChanged = json['FullName_changed'];
    emailChanged = json['email_changed'];
    passwordChanged = json['password_changed'];
  }
}
