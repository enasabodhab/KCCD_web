class GetSponsorshipRequestByIDModel {
  late String message;
  late SponsorshipRequest sponsorshipRequest;

  GetSponsorshipRequestByIDModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    sponsorshipRequest = SponsorshipRequest.fromJson(json['sponsorship_request']);
  }
}

class SponsorshipRequest {
  late int id;
  late int userId;
  late int sectorId;
  late String address;
  late int numberOfChildren;
  late String housingType;
  late String housingCondition;
  late String status;
  late String? notes;
  late String userPhoneNumber;
  late String? landLineNumber;
  late String trusteeName;
  late String trusteeRelationshipType;
  late String sponsorName;
  late String sponsorRelationshipType;

  List<FamilyMemberModel> familyMembers = [];

  SponsorshipRequest.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    userId = json['UserID'] ?? 0;
    sectorId = json['SectorID'] ?? 0;
    address = json['Address'] ?? '';
    numberOfChildren = json['NumberOfChildren'] ?? 0;
    housingType = json['HousingType'] ?? '';
    housingCondition = json['HousingCondition'] ?? '';
    status = json['Status'] ?? '';
    notes = json['Notes'];
    userPhoneNumber = json['UserPhoneNumber'] ?? '';
    landLineNumber = json['LandLineNumber'];
    trusteeName = json['TrusteeName'] ?? '';
    trusteeRelationshipType = json['TrusteeRelationshipType'] ?? '';
    sponsorName = json['SponsorName'] ?? '';
    sponsorRelationshipType = json['SponsorRelationshipType'] ?? '';

    if (json['FamilyMembers'] != null) {
      familyMembers = List<FamilyMemberModel>.from(
        json['FamilyMembers'].map((e) => FamilyMemberModel.fromJson(e)),
      );
    }
  }
}

class FamilyMemberModel {
  late int id;
  late int familySponsorshipRequestId;
  late String relationshipType;
  late String threePartName;
  late String nationalNumber;
  late String? maritalStatus;
  late String? healthStatus;
  late String? causeOfDeath;
  late int sponsor;
  late int trustee;
  late String createdAt;
  late String updatedAt;

  FamilyMemberModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    familySponsorshipRequestId = json['FamilySponsorshipRequestID'] ?? 0;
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
