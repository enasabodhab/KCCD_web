class GetAllVolunteersModel {
  late int count;
  late List<VolunteerModel> volunteers;

  GetAllVolunteersModel.fromJson(Map<String, dynamic> json) {
    count = json['count'] ?? 0;
    volunteers = [];

    if (json['volunteers'] != null) {
      for (var item in json['volunteers']) {
        volunteers.add(VolunteerModel.fromJson(item));
      }
    }
  }
}
class VolunteerModel {
  late int volunteerId;
  late String fullName;
  late String motherFullName;
  late String gender;
  late String birthDate;
  late String age;
  late String nationalId;
  late String placeOfBirth;
  late String detailedAddress;
  late String healthStatus;
  late String diseaseName;
  late String educationLevel;
  late String educationField;
  late String studyYear;
  late String specialization;
  late String previousVolunteerDuration;
  late String skills;
  late String availableTime;
  late String aboutYou;
  late String phoneNumber;
  late String personalImageUrl;
  late String cvUrl;
  late String status;
  String? removalReason;

  late List<VolunteerProgramModel> programs;

  VolunteerModel.fromJson(Map<String, dynamic> json) {
    volunteerId = json['volunteer_id'] ?? 0;
    fullName = json['FullName'] ?? '';
    motherFullName = json['MotherFullName'] ?? '';
    gender = json['gender'] ?? '';
    birthDate = json['BirthDate'] ?? '';
    age = json['age'] ?? '';
    nationalId = json['NationalID'] ?? '';
    placeOfBirth = json['place_of_birth'] ?? '';
    detailedAddress = json['DetailedAddress'] ?? '';
    healthStatus = json['health_status'] ?? '';
    diseaseName = json['disease_name'] ?? '';
    educationLevel = json['education_level'] ?? '';
    educationField = json['education_field'] ?? '';
    studyYear = json['study_year'] ?? '';
    specialization = json['specialization'] ?? '';
    previousVolunteerDuration = json['previous_volunteer_duration'] ?? '';
    skills = json['skills'] ?? '';
    availableTime = json['available_time'] ?? '';
    aboutYou = json['about_you'] ?? '';
    phoneNumber = json['phone_number'] ?? '';
    personalImageUrl = json['personal_image_url'] ?? '';
    cvUrl = json['cv_url'] ?? '';
    status = json['status'] ?? '';
    removalReason = json['removal_reason'];

    programs = [];
    if (json['programs'] != null) {
      for (var item in json['programs']) {
        programs.add(VolunteerProgramModel.fromJson(item));
      }
    }
  }
}
class VolunteerProgramModel {
  late int id;
  late String name;
  late String startedAt;
  String? endedAt;
  late bool isCurrent;
  late String status;
  String? removalReason;

  VolunteerProgramModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? '';
    startedAt = json['started_at'] ?? '';
    endedAt = json['ended_at'];
    isCurrent = json['is_current'] ?? false;
    status = json['status'] ?? '';
    removalReason = json['removal_reason'];
  }
}
