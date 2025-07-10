class GetProgrambyIDModel {
  late bool status;
  late ProgramDetails data;

  GetProgrambyIDModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] ?? false;
    data = ProgramDetails.fromJson(json['data']);
  }
}

class ProgramDetails {
  late int id;
  late String ProgramName;
  late String ProgramDescription;
  late int MaxVolunteers;
  late int ActualVolunteers;
  late String Admin;
  late List<String> WorkTimes;

  ProgramDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    ProgramName = json['ProgramName'] ?? '';
    ProgramDescription = json['ProgramDescription'] ?? '';
    MaxVolunteers = json['MaxVolunteers']??0;
    ActualVolunteers = json['ActualVolunteers']??0;
    Admin = json['Admin']??'لم يتم تعيين أدمن للبرنامج بعد '; // ممكن تغيره لاحقًا إذا عرفت نوعه
    WorkTimes = List<String>.from(json['WorkTimes'] ?? []);
  }
}
