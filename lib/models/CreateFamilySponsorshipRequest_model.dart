class CreateFamilySponsorshipRequestModel {
  late String message;
  late String userPhoneNumber;
  Family? family;

  CreateFamilySponsorshipRequestModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    userPhoneNumber = json['UserPhoneNumber'] ?? '';
    if (json['family_sponsorship_request'] != null) {
      family = Family.fromJson(json['family_sponsorship_request']);
    }
  }
}

class Family {
  late int userId;
  late int numberOfChildren;
  late int sectorId;
  late String landLineNumber;
  late String address;
  late String housingCondition;
  late String housingType;
  late String createdAt;
  late String updatedAt;
  late int id;

  List<FamilyMember>? familyMembers;

  Family.fromJson(Map<String, dynamic> json) {
    userId = json['UserID'] ?? 0;
    numberOfChildren = json['NumberOfChildren'] ?? 0;
    sectorId = json['SectorID'] ?? 0;
    landLineNumber = json['LandLineNumber'] ?? '';
    address = json['Address'] ?? '';
    housingCondition = json['HousingCondition'] ?? '';
    housingType = json['HousingType'] ?? '';
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    id = json['id'] ?? 0;
    if (json['member_sponsorship_requests'] != null) {
      familyMembers = List<FamilyMember>.from(
        json['member_sponsorship_requests'].map((e) => FamilyMember.fromJson(e)),
      );
    }
  }
}

class FamilyMember {
  late int id;
  late int familyId;
  late String relationshipType;
  late String threePartName;
  late String nationalNumber;
  String? maritalStatus;
  late String healthStatus;
  String? causeOfDeath;
  late int sponsor;
  late int trustee;
  late String createdAt;
  late String updatedAt;

  FamilyMember.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    familyId = json['FamilySponsorshipRequestID'] ?? 0;
    relationshipType = json['RelationshipType'] ?? '';
    threePartName = json['ThreePartName'] ?? '';
    nationalNumber = json['NationalNumber'] ?? '';
    maritalStatus = json['MaritalStatus'];
    healthStatus = json['HealthStatus'] ?? '';
    causeOfDeath = json['CauseOfDeath'];
    sponsor = json['Sponsor'] ?? 0;
    trustee = json['Trustee'] ?? 0;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }
}
