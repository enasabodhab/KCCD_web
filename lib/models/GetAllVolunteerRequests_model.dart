class GetAllVolunteerRequestsModel {
  late Map<String, int> statistics;
  late List<VolunteerRequestModel> requests;

  GetAllVolunteerRequestsModel.fromJson(Map<String, dynamic> json) {
    // تحويل الإحصائيات
    statistics = {};
    if (json['statistics'] != null) {
      json['statistics'].forEach((key, value) {
        statistics[key] = value;
      });
    }

    // تحويل الطلبات
    requests = [];
    if (json['requests'] != null) {
      for (var element in json['requests']) {
        requests.add(VolunteerRequestModel.fromJson(element));
      }
    }
  }
}

class VolunteerRequestModel {
  late int requestId;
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
  late String rejectionReason;
  late List<ProgramModel> programs;

  VolunteerRequestModel.fromJson(Map<String, dynamic> json) {
    requestId = json['request_id'] ?? 0;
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
    rejectionReason = json['rejection_reason'] ?? '';
    programs = [];

    if (json['programs'] != null) {
      for (var item in json['programs']) {
        programs.add(ProgramModel.fromJson(item));
      }
    }
  }
}
class ProgramModel {
  late int id;
  late String name;
  late int maxVolunteers;
  late int actualVolunteers;
  late int isAccepted;

  ProgramModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? '';
    maxVolunteers = json['max_volunteers'] ?? 0;
    actualVolunteers = json['actual_volunteers'] ?? 0;
    isAccepted = json['is_accepted'] ?? 0;
  }
}
