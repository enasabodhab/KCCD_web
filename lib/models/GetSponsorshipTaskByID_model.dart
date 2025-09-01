// // class GetSponsorshipTaskByIDModel {
// //   late bool success;
// //   late SponsorshipTaskDetails data;
// //   late String message;
// //
// //   GetSponsorshipTaskByIDModel.fromJson(Map<String, dynamic> json) {
// //     success = json['success'] ?? false;
// //     message = json['message'] ?? '';
// //     data = SponsorshipTaskDetails.fromJson(json['data'] ?? {});
// //   }
// // }
// //
// // class SponsorshipTaskDetails {
// //   late int taskId;
// //   late String taskStatus;
// //   late String taskDescription;
// //   late String dueDate;
// //   late String assignedAt;
// //   late String? startedAt;
// //   late String? completedAt;
// //   late String? sponsorName;
// //   late String? sectorName;
// //   late String? familyClassification;
// //   late String? familyStatus;
// //   late TrusteeInformation trusteeInformation;
// //   late List<VolunteerInfo> volunteers;
// //
// //   SponsorshipTaskDetails.fromJson(Map<String, dynamic> json) {
// //     taskId = json['TaskID'] ?? 0;
// //     taskStatus = json['TaskStatus'] ?? '';
// //     taskDescription = json['TaskDescription'] ?? '';
// //     dueDate = json['DueDate'] ?? '';
// //     assignedAt = json['assigned_at'] ?? '';
// //     startedAt = json['started_at']?? '-';
// //     completedAt = json['completed_at']?? '-';
// //     sponsorName = json['SponsorName']?? '-';
// //     sectorName = json['SectorName']?? '-';
// //     familyClassification = json['FamilyClassification'];
// //     familyStatus = json['FamilyStatus'];
// //     trusteeInformation = TrusteeInformation.fromJson(json['TrusteeInformation'] ?? {});
// //
// //     volunteers = [];
// //     if (json['Volunteers'] != null && json['Volunteers'] is List) {
// //       for (var item in json['Volunteers']) {
// //         volunteers.add(VolunteerInfo.fromJson(item));
// //       }
// //     }
// //   }
// // }
// //
// // class TrusteeInformation {
// //   late String trusteeName;
// //   late String nationalNumber;
// //   late String relationshipType;
// //   late String maritalStatus;
// //   late String healthStatus;
// //
// //   TrusteeInformation.fromJson(Map<String, dynamic> json) {
// //     trusteeName = json['TrusteeName'] ?? '';
// //     nationalNumber = json['NationalNumber'] ?? '';
// //     relationshipType = json['RelationshipType'] ?? '';
// //     maritalStatus = json['MaritalStatus'] ?? '';
// //     healthStatus = json['HealthStatus'] ?? '';
// //   }
// // }
// //
// // class VolunteerInfo {
// //   late int volunteerId;
// //   late String volunteerName;
// //   late String volunteerGender;
// //   late String volunteerSector;
// //
// //   VolunteerInfo.fromJson(Map<String, dynamic> json) {
// //     volunteerId = json['volunteer_id'] ?? 0;
// //     volunteerName = json['volunteer_name'] ?? '';
// //     volunteerGender = json['volunteer_gender'] ?? '';
// //     volunteerSector = json['volunteer_sector'] ?? '';
// //   }
// // }
// class GetSponsorshipTaskByIDModel {
//   late bool success;
//   late SponsorshipTaskDetails data;
//   late String message;
//
//   GetSponsorshipTaskByIDModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'] ?? false;
//     message = json['message'] ?? '';
//     data = SponsorshipTaskDetails.fromJson(json['data'] ?? {});
//   }
// }
//
// class SponsorshipTaskDetails {
//   late int taskId;
//   late String taskStatus;
//   late String taskType;
//   late int? familyId;
//   late int familySponsorshipRequestId;
//   late String? classification;
//   late String taskDescription;
//   late String dueDate;
//   late String assignedAt;
//   late String? startedAt;
//   late String? completedAt;
//   late String? detectionDate;
//   late String sectorName;
//   late String? notes;
//   late TrusteeInformation trusteeInformation;
//   late SponsorInformation sponsorInformation;
//   late DetectionResponsibleVolunteer detectionResponsibleVolunteer;
//   late Map<String, VolunteerInfo> theRestOfVolunteerTeamMembers;
//
//   SponsorshipTaskDetails.fromJson(Map<String, dynamic> json) {
//     taskId = json['TaskID'] ?? 0;
//     taskStatus = json['TaskStatus'] ?? '';
//     taskType = json['TaskType'] ?? '';
//     familyId = json['FamilyID'];
//     familySponsorshipRequestId = json['FamilySponsorshipRequestID'] ?? 0;
//     classification = json['Classification'];
//     taskDescription = json['TaskDescription'] ?? '';
//     dueDate = json['DueDate'] ?? '';
//     assignedAt = json['assigned_at'] ?? '';
//     startedAt = json['started_at'];
//     completedAt = json['completed_at'];
//     detectionDate = json['DetectionDate'];
//     sectorName = json['SectorName'] ?? '';
//     notes = json['Notes'];
//
//     // معالجة TrusteeInformation
//     trusteeInformation = TrusteeInformation.fromJson(json['TrusteeInformation'] ?? {});
//
//     // معالجة SponsorInformation
//     sponsorInformation = SponsorInformation.fromJson(json['SponsorInformation'] ?? {});
//
//     // معالجة DetectionResponsibleVolunteer
//     detectionResponsibleVolunteer = DetectionResponsibleVolunteer.fromJson(json['DetectionResponsibleVolunteer'] ?? {});
//
//     // معالجة TheRestOfVolunteerTeamMembers
//     theRestOfVolunteerTeamMembers = {};
//     if (json['TheRestOfVolunteerTeamMembers'] != null) {
//       json['TheRestOfVolunteerTeamMembers'].forEach((key, value) {
//         theRestOfVolunteerTeamMembers[key] = VolunteerInfo.fromJson(value);
//       });
//     }
//   }
// }
//
// class TrusteeInformation {
//   late String threePartName;
//   late String relationshipType;
//   late int? userId;
//
//   TrusteeInformation({
//     this.threePartName = '',
//     this.relationshipType = '',
//     this.userId,
//   });
//
//   factory TrusteeInformation.fromJson(Map<String, dynamic> json) {
//     return TrusteeInformation(
//       threePartName: json['ThreePartName'] ?? '',
//       relationshipType: json['RelationshipType'] ?? '',
//       userId: json['UserID'],
//     );
//   }
// }
//
// class SponsorInformation {
//   late String threePartName;
//   late String relationshipType;
//
//   SponsorInformation({
//     this.threePartName = '',
//     this.relationshipType = '',
//   });
//
//   factory SponsorInformation.fromJson(Map<String, dynamic> json) {
//     return SponsorInformation(
//       threePartName: json['ThreePartName'] ?? '',
//       relationshipType: json['RelationshipType'] ?? '',
//     );
//   }
// }
//
// class DetectionResponsibleVolunteer {
//   late int volunteerId;
//   late String threePartName;
//   late String gender;
//   late String sector;
//
//   DetectionResponsibleVolunteer({
//     this.volunteerId = 0,
//     this.threePartName = '',
//     this.gender = '',
//     this.sector = '',
//   });
//
//   factory DetectionResponsibleVolunteer.fromJson(Map<String, dynamic> json) {
//     return DetectionResponsibleVolunteer(
//       volunteerId: json['VolunteerID'] ?? 0,
//       threePartName: json['ThreePartName'] ?? '',
//       gender: json['Gender'] ?? '',
//       sector: json['Sector'] ?? '',
//     );
//   }
// }
//
// class VolunteerInfo {
//   late int volunteerId;
//   late String threePartName;
//   late String gender;
//   late String sector;
//
//   VolunteerInfo({
//     this.volunteerId = 0,
//     this.threePartName = '',
//     this.gender = '',
//     this.sector = '',
//   });
//
//   factory VolunteerInfo.fromJson(Map<String, dynamic> json) {
//     return VolunteerInfo(
//       volunteerId: json['VolunteerID'] ?? 0,
//       threePartName: json['ThreePartName'] ?? '',
//       gender: json['Gender'] ?? '',
//       sector: json['Sector'] ?? '',
//     );
//   }
// }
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
  late String taskType;
  late int? familyId;
  late int familySponsorshipRequestId;
  late String? classification;
  late String taskDescription;
  late String dueDate;
  late String assignedAt;
  late String? startedAt;
  late String? completedAt;
  late String? detectionDate;
  late String sectorName;
  late String? notes;
  late TrusteeInformation trusteeInformation;
  late SponsorInformation sponsorInformation;
  late DetectionResponsibleVolunteer detectionResponsibleVolunteer;
  late List<VolunteerInfo> theRestOfVolunteerTeamMembers;

  SponsorshipTaskDetails.fromJson(Map<String, dynamic> json) {
    taskId = json['TaskID'] ?? 0;
    taskStatus = json['TaskStatus'] ?? '';
    taskType = json['TaskType'] ?? '';
    familyId = json['FamilyID'];
    familySponsorshipRequestId = json['FamilySponsorshipRequestID'] ?? 0;
    classification = json['Classification'];
    taskDescription = json['TaskDescription'] ?? '';
    dueDate = json['DueDate'] ?? '';
    assignedAt = json['assigned_at'] ?? '';
    startedAt = json['started_at'];
    completedAt = json['completed_at'];
    detectionDate = json['DetectionDate'];
    sectorName = json['SectorName'] ?? '';
    notes = json['Notes'];

    // معالجة TrusteeInformation
    trusteeInformation = TrusteeInformation.fromJson(json['TrusteeInformation'] ?? {});

    // معالجة SponsorInformation
    sponsorInformation = SponsorInformation.fromJson(json['SponsorInformation'] ?? {});

    // معالجة DetectionResponsibleVolunteer
    detectionResponsibleVolunteer = DetectionResponsibleVolunteer.fromJson(json['DetectionResponsibleVolunteer'] ?? {});

    // معالجة TheRestOfVolunteerTeamMembers كقائمة
    theRestOfVolunteerTeamMembers = [];
    if (json['TheRestOfVolunteerTeamMembers'] != null && json['TheRestOfVolunteerTeamMembers'] is List) {
      for (var item in json['TheRestOfVolunteerTeamMembers']) {
        theRestOfVolunteerTeamMembers.add(VolunteerInfo.fromJson(item));
      }
    }
  }
}

class TrusteeInformation {
  late String threePartName;
  late String relationshipType;
  late int? userId;

  TrusteeInformation({
    this.threePartName = '',
    this.relationshipType = '',
    this.userId,
  });

  factory TrusteeInformation.fromJson(Map<String, dynamic> json) {
    return TrusteeInformation(
      threePartName: json['ThreePartName'] ?? '',
      relationshipType: json['RelationshipType'] ?? '',
      userId: json['UserID'],
    );
  }
}

class SponsorInformation {
  late String threePartName;
  late String relationshipType;

  SponsorInformation({
    this.threePartName = '',
    this.relationshipType = '',
  });

  factory SponsorInformation.fromJson(Map<String, dynamic> json) {
    return SponsorInformation(
      threePartName: json['ThreePartName'] ?? '',
      relationshipType: json['RelationshipType'] ?? '',
    );
  }
}

class DetectionResponsibleVolunteer {
  late int volunteerId;
  late String threePartName;
  late String gender;
  late String sector;

  DetectionResponsibleVolunteer({
    this.volunteerId = 0,
    this.threePartName = '',
    this.gender = '',
    this.sector = '',
  });

  factory DetectionResponsibleVolunteer.fromJson(Map<String, dynamic> json) {
    return DetectionResponsibleVolunteer(
      volunteerId: json['VolunteerID'] ?? 0,
      threePartName: json['ThreePartName'] ?? '',
      gender: json['Gender'] ?? '',
      sector: json['Sector'] ?? '',
    );
  }
}

class VolunteerInfo {
  late int volunteerId;
  late String threePartName;
  late String gender;
  late String sector;

  VolunteerInfo({
    this.volunteerId = 0,
    this.threePartName = '',
    this.gender = '',
    this.sector = '',
  });

  factory VolunteerInfo.fromJson(Map<String, dynamic> json) {
    return VolunteerInfo(
      volunteerId: json['VolunteerID'] ?? 0,
      threePartName: json['ThreePartName'] ?? '',
      gender: json['Gender'] ?? '',
      sector: json['Sector'] ?? '',
    );
  }
}