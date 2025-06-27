class GetAllAdminsModel {
  late List<AdminDataModel> admins;

  GetAllAdminsModel.fromJson(List<dynamic> jsonList) {
    admins = [];
    for (var element in jsonList) {
      admins.add(AdminDataModel.fromJson(element));
    }
  }
}

class AdminDataModel {
  late int id;
  late String FullName;
  late String email;
  late ProgramModel program;

  AdminDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    FullName = json['FullName'] ?? '';
    email = json['email'] ?? '';
    program = ProgramModel.fromJson(json['program'] ?? {});
  }
}

class ProgramModel {
  late int id;
  late String ProgramName;

  ProgramModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    ProgramName = json['ProgramName'] ?? '';
  }
}
