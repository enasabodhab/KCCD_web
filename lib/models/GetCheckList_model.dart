class GetCheckListModel {
  late int totalCount;
  late List<FamilyDetectionResult> results;

  GetCheckListModel.fromJson(Map<String, dynamic> json) {
    totalCount = json['TotalCount'] ?? 0;

    results = [];
    if (json['results'] != null) {
      for (var element in json['results']) {
        results.add(FamilyDetectionResult.fromJson(element));
      }
    }
  }
}

class FamilyDetectionResult {
  late int familyDetectionID;
  late String classificationSnapshot;
  late String address;
  late String housingType;
  late String housingCondition;
  late int numberOfChildren;
  late String priority;
  late String detectionDate;
  late String trusteeName;
  late String trusteeRelationshipType;
  late int activatedByUserID;

  FamilyDetectionResult.fromJson(Map<String, dynamic> json) {
    familyDetectionID = json['FamilyDetectionID'] ?? 0;
    classificationSnapshot = json['ClassificationSnapshot'] ?? '';
    address = json['Address'] ?? '';
    housingType = json['HousingType'] ?? '';
    housingCondition = json['HousingCondition'] ?? '';
    numberOfChildren = json['NumberOfChildren'] ?? 0;
    priority = json['Priority'] ?? '';
    detectionDate = json['DetectionDate'] ?? '';
    trusteeName = json['TrusteeName'] ?? '';
    trusteeRelationshipType = json['TrusteeRelationshipType'] ?? '';
    activatedByUserID = json['ActivatedByUserID'] ?? 0;
  }
}