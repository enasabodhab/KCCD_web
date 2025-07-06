class UpdateMaxProgramVolunteersModel {
  late String message;
  Program? program;

  UpdateMaxProgramVolunteersModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['program'] != null) {
      program = Program.fromJson(json['program']);
    }
  }
}

class Program {
  late int id;
  late String ProgramName;
  late String ProgramDescription;
  late String MaxVolunteers;
  String? ActualVolunteers;
  late String created_at;
  late String updated_at;

  Program.fromJson(Map<String, dynamic> json) {
    id = json['id']??0;
    ProgramName = json['ProgramName']??'';
    ProgramDescription = json['ProgramDescription']??'';
    MaxVolunteers = json['MaxVolunteers']??'';
    ActualVolunteers = json['ActualVolunteers']??'';
    created_at = json['created_at']??'';
    updated_at = json['updated_at']??'';
  }
}
