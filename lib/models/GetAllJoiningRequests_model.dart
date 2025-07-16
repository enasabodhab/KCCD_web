class GetAllJoiningRequestsModel {
  late StatisticsModel statistics;
  late List<VolunteerRequestModel> requests;

  GetAllJoiningRequestsModel.fromJson(Map<String, dynamic> json) {
    statistics = StatisticsModel.fromJson(json['statistics']);
    requests = [];
    if (json['requests'] != null) {
      for (var element in json['requests']) {
        requests.add(VolunteerRequestModel.fromJson(element));
      }
    }
  }
}
class StatisticsModel {
  late String type;
  late int count;
  late int of;
  late String label;

  StatisticsModel.fromJson(Map<String, dynamic> json) {
    type = json['type'] ?? '';
    count = json['count'] ?? 0;
    of = json['of'] ?? 0;
    label = json['label'] ?? '';
  }
}
class VolunteerRequestModel {
  late int requestId;
  late String joiningReason;
  late String status;
  late String createdAt;
  late String updatedAt;

  late VolunteerjoiningModel volunteer;
  late List<ProgramJoiningRequestModel> programs;

  VolunteerRequestModel.fromJson(Map<String, dynamic> json) {
    requestId = json['id'] ?? 0;
    joiningReason = json['JoiningReason'] ?? '';
    status = json['Status'] ?? '';
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';

    volunteer = VolunteerjoiningModel.fromJson(json['volunteer']);
    programs = [];

    if (json['k_c_c_d_programs_joining_requests'] != null) {
      for (var item in json['k_c_c_d_programs_joining_requests']) {
        programs.add(ProgramJoiningRequestModel.fromJson(item));
      }
    }
  }
}
class VolunteerjoiningModel {
  late int id;
  late int userId;
  late int sectorId;
  late String birthDate;
  late String firstName;
  late String fatherName;
  late String lastName;
  late String motherFullName;
  late String gender;
  late String placeOfBirth;
  late String detailedAddress;
  late String nationalId;
  late String healthStatus;
  late String diseaseName;
  late String educationLevel;
  late String studyYear;
  late String educationField;
  late String specialization;
  late String previousVolunteerDuration;
  late String skills;
  late String availableTime;
  late String aboutYou;
  late String personalImage;
  late String cv;
  late String status;
  late String? removalReason;
  late String createdAt;
  late String updatedAt;
  late String age;

  VolunteerjoiningModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    userId = json['UserID'] ?? 0;
    sectorId = json['SectorID'] ?? 0;
    birthDate = json['BirthDate'] ?? '';
    firstName = json['FirstName'] ?? '';
    fatherName = json['FatherName'] ?? '';
    lastName = json['LastName'] ?? '';
    motherFullName = json['MotherFullName'] ?? '';
    gender = json['Gender'] ?? '';
    placeOfBirth = json['PlaceOfBirth'] ?? '';
    detailedAddress = json['DetailedAddress'] ?? '';
    nationalId = json['NationalID'] ?? '';
    healthStatus = json['HealthStatus'] ?? '';
    diseaseName = json['DiseaseName'] ?? '';
    educationLevel = json['EducationLevel'] ?? '';
    studyYear = json['StudyYear'] ?? '';
    educationField = json['EducationField'] ?? '';
    specialization = json['Specialization'] ?? '';
    previousVolunteerDuration = json['PreviousVolunteerDuration'] ?? '';
    skills = json['Skills'] ?? '';
    availableTime = json['AvailableTime'] ?? '';
    aboutYou = json['AboutYou'] ?? '';
    personalImage = json['PersonalImage'] ?? '';
    cv = json['CV'] ?? '';
    status = json['Status'] ?? '';
    removalReason = json['RemovalReason'];
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    age = json['age'] ?? '';
  }
}
class ProgramJoiningRequestModel {
  late int id;
  late int userId;
  late int volunteerId;
  late int joiningRequestId;
  late int kccdProgramId;
  late int? isAccepted;
  late String createdAt;
  late String updatedAt;

  late ProgramModel program;

  ProgramJoiningRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    userId = json['UserID'] ?? 0;
    volunteerId = json['VolunteerID'] ?? 0;
    joiningRequestId = json['JoiningRequestID'] ?? 0;
    kccdProgramId = json['KCCDProgramID'] ?? 0;
    isAccepted = json['IsAccepted'];
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';

    program = ProgramModel.fromJson(json['k_c_c_d_program']);
  }
}
class ProgramModel {
  late int id;
  late String programName;
  late String programDescription;
  late int maxVolunteers;
  late int actualVolunteers;
  late String createdAt;
  late String updatedAt;

  ProgramModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    programName = json['ProgramName'] ?? '';
    programDescription = json['ProgramDescription'] ?? '';
    maxVolunteers = json['MaxVolunteers'] ?? 0;
    actualVolunteers = json['ActualVolunteers'] ?? 0;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }
}
