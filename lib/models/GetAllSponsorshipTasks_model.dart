// class GetAllSponsorshipTasksModel {
//   late bool success;
//   late List<SponsorshipTaskModel> data;
//   late String message;
//
//   GetAllSponsorshipTasksModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'] ?? false;
//     message = json['message'] ?? '';
//
//     data = [];
//     if (json['data'] != null && json['data'] is List) {
//       for (var item in json['data']) {
//         data.add(SponsorshipTaskModel.fromJson(item));
//       }
//     }
//   }
// }
//
// class SponsorshipTaskModel {
//   late int id;
//   late String status;
//   late String dueDate;
//   late int volunteersCount;
//   late String? trusteeName;
//   late String? sectorName;
//   late String detectionDate;
//
//   SponsorshipTaskModel.fromJson(Map<String, dynamic> json) {
//     id = json['id'] ?? 0;
//     status = json['Status'] ?? '';
//     dueDate = json['DueDate'] ?? '';
//     volunteersCount = json['VolunteersCount'] ?? 0;
//     trusteeName = json['TrusteeName'];
//     sectorName = json['SectorName'];
//     detectionDate = json['DetectionDate'] ?? '';
//   }
// }
class GetAllSponsorshipTasksModel {
  late bool success;
  late int totalCount;
  late List<SponsorshipTaskModel> data;
  late String message;

  GetAllSponsorshipTasksModel.fromJson(Map<String, dynamic> json) {
    success = json['success'] ?? false;
    totalCount = json['total_count'] ?? 0;
    message = json['message'] ?? '';

    data = [];
    if (json['data'] != null && json['data'] is List) {
      for (var item in json['data']) {
        data.add(SponsorshipTaskModel.fromJson(item));
      }
    }
  }
}

class SponsorshipTaskModel {
  late int id;
  late String status;
  late String dueDate;
  late int volunteerTeamCount;
  late String taskType;
  late int? familyId;
  late int familySponsorshipRequestId;
  late String? classification;
  late TrusteeInformation trusteeInformation;
  late SponsorInformation sponsorInformation;
  late String sectorName;
  late String? detectionDate;

  SponsorshipTaskModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    status = json['Status'] ?? '';
    dueDate = json['DueDate'] ?? '';
    volunteerTeamCount = json['VolunteerTeamCount'] ?? 0;
    taskType = json['TaskType'] ?? '';
    familyId = json['FamilyID'];
    familySponsorshipRequestId = json['FamilySponsorshipRequestID'] ?? 0;
    classification = json['Classification'];
    sectorName = json['SectorName'] ?? '';
    detectionDate = json['DetectionDate'];

    // معالجة TrusteeInformation
    if (json['TrusteeInformation'] != null && json['TrusteeInformation'] is Map) {
      trusteeInformation = TrusteeInformation.fromJson(json['TrusteeInformation']);
    } else {
      trusteeInformation = TrusteeInformation();
    }

    // معالجة SponsorInformation
    if (json['SponsorInformation'] != null && json['SponsorInformation'] is Map) {
      sponsorInformation = SponsorInformation.fromJson(json['SponsorInformation']);
    } else {
      sponsorInformation = SponsorInformation();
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

  TrusteeInformation.fromJson(Map<String, dynamic> json) {
    threePartName = json['ThreePartName'] ?? '';
    relationshipType = json['RelationshipType'] ?? '';
    userId = json['UserID'];
  }

  Map<String, dynamic> toJson() {
    return {
      'ThreePartName': threePartName,
      'RelationshipType': relationshipType,
      'UserID': userId,
    };
  }
}

class SponsorInformation {
  late String threePartName;
  late String relationshipType;

  SponsorInformation({
    this.threePartName = '',
    this.relationshipType = '',
  });

  SponsorInformation.fromJson(Map<String, dynamic> json) {
    threePartName = json['ThreePartName'] ?? '';
    relationshipType = json['RelationshipType'] ?? '';
  }

  Map<String, dynamic> toJson() {
    return {
      'ThreePartName': threePartName,
      'RelationshipType': relationshipType,
    };
  }
}