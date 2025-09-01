class GetAllFamiliesModel {
  late int numberOfResults;
  late List<FamilyDetectionResult> data;

  GetAllFamiliesModel.fromJson(Map<String, dynamic> json) {
    numberOfResults = json['NumberOfResults'] ?? 0;

    data = [];
    if (json['data'] != null && json['data'] is List) {
      for (var element in json['data']) {
        data.add(FamilyDetectionResult.fromJson(element));
      }
    }
  }
}

class FamilyDetectionResult {
  late int familyId;
  late String trusteeName;
  late String trusteeRelationshipType;
  late String sponsorName;
  late String sponsorRelationshipType;
  late int numberOfChildren;
  late String classification;
  late String totalBalance;
  late String trusteePhoneNumber;

  FamilyDetectionResult.fromJson(Map<String, dynamic> json) {
    familyId = json['FamilyID'] ?? 0;
    trusteeName = json['TrusteeName'] ?? '';
    trusteeRelationshipType = json['TrusteeRelationshipType'] ?? '';
    sponsorName = json['SponsorName'] ?? '';
    sponsorRelationshipType = json['SponsorRelationshipType'] ?? '';
    numberOfChildren = json['NumberOfChildren'] ?? 0;
    classification = json['Classification'] ?? '';
    totalBalance = json['TotalBalance'] ?? '0.00';
    trusteePhoneNumber = json['TrusteePhoneNumber'] ?? '';
  }
}