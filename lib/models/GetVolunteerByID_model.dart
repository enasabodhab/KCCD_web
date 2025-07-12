class GetVolunteerByIDModel {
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
  late String removalReason;

  List<ProgramModel> programs = [];

  GetVolunteerByIDModel.fromJson(Map<String, dynamic> json) {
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
    diseaseName = json['disease_name'] ?? '--';
    educationLevel = json['education_level'] ?? '';
    educationField = json['education_field'] ?? '';
    studyYear = json['study_year'] ?? '--';
    specialization = json['specialization'] ?? '';
    previousVolunteerDuration = json['previous_volunteer_duration'] ?? '';
    skills = json['skills'] ?? '';
    availableTime = json['available_time'] ?? '';
    aboutYou = json['about_you'] ?? '';
    phoneNumber = json['phone_number'] ?? '';
    personalImageUrl = json['personal_image_url'] ?? '';
    cvUrl = json['cv_url'] ?? '';
    status = json['status'] ?? '';
    removalReason = json['removal_reason'] ?? '';

    if (json['programs'] != null) {
      programs = List<ProgramModel>.from(
        json['programs'].map((e) => ProgramModel.fromJson(e)),
      );
    }
  }
}

class ProgramModel {
  late int id;
  late String name;
  late String startedAt;
  late String? endedAt;
  late bool isCurrent;
  late String status;
  late String? removalReason;

  ProgramModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? '';
    startedAt = json['started_at'] ?? '';
    endedAt = json['ended_at'];
    isCurrent = json['is_current'] ?? false;
    status = json['status'] ?? '';
    removalReason = json['removal_reason'];
  }
}
