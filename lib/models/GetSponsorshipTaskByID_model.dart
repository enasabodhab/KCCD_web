class GetSponsorshipTaskByIDModel {
  late bool success;
  late SponsorshipTaskDetails data;
  late String message;

  GetSponsorshipTaskByIDModel.fromJson(Map<String, dynamic> json) {
    success = json['success'] ?? false;
    message = json['message'] ?? '';
    data = SponsorshipTaskDetails.fromJson(json['data'] ?? {});
  }
}

class SponsorshipTaskDetails {
  late int taskId;
  late String taskStatus;
  late String taskDescription;
  late String dueDate;
  late String assignedAt;
  late String? startedAt;
  late String? completedAt;
  late String? sponsorName;
  late String? sectorName;
  late String? familyClassification;
  late String? familyStatus;
  late TrusteeInformation trusteeInformation;
  late List<VolunteerInfo> volunteers;

  SponsorshipTaskDetails.fromJson(Map<String, dynamic> json) {
    taskId = json['TaskID'] ?? 0;
    taskStatus = json['TaskStatus'] ?? '';
    taskDescription = json['TaskDescription'] ?? '';
    dueDate = json['DueDate'] ?? '';
    assignedAt = json['assigned_at'] ?? '';
    startedAt = json['started_at']?? '-';
    completedAt = json['completed_at']?? '-';
    sponsorName = json['SponsorName']?? '-';
    sectorName = json['SectorName']?? '-';
    familyClassification = json['FamilyClassification'];
    familyStatus = json['FamilyStatus'];
    trusteeInformation = TrusteeInformation.fromJson(json['TrusteeInformation'] ?? {});

    volunteers = [];
    if (json['Volunteers'] != null && json['Volunteers'] is List) {
      for (var item in json['Volunteers']) {
        volunteers.add(VolunteerInfo.fromJson(item));
      }
    }
  }
}

class TrusteeInformation {
  late String trusteeName;
  late String nationalNumber;
  late String relationshipType;
  late String maritalStatus;
  late String healthStatus;

  TrusteeInformation.fromJson(Map<String, dynamic> json) {
    trusteeName = json['TrusteeName'] ?? '';
    nationalNumber = json['NationalNumber'] ?? '';
    relationshipType = json['RelationshipType'] ?? '';
    maritalStatus = json['MaritalStatus'] ?? '';
    healthStatus = json['HealthStatus'] ?? '';
  }
}

class VolunteerInfo {
  late int volunteerId;
  late String volunteerName;
  late String volunteerGender;
  late String volunteerSector;

  VolunteerInfo.fromJson(Map<String, dynamic> json) {
    volunteerId = json['volunteer_id'] ?? 0;
    volunteerName = json['volunteer_name'] ?? '';
    volunteerGender = json['volunteer_gender'] ?? '';
    volunteerSector = json['volunteer_sector'] ?? '';
  }
}