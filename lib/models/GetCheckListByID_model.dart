class GetCheckListByIDModel {
  late int familyDetectionID;
  late String detectionStatus;
  late String detectionDate;
  late String classificationSnapshot;
  late String priority;
  late String address;
  late String housingType;
  late String housingCondition;
  late int numberOfChildren;
  late dynamic totalBalance;
  late int familyBookNumber;
  late dynamic notes;
  late int activatedByUserID;
  late String activatedByUserName;
  late String trusteeName;
  late String trusteeRelationshipType;
  late List<FamilyMember> familyMembers;
  late List<Child> children;
  late List<String> familyRejectionReasons;
  late List<Document> documents;

  GetCheckListByIDModel.fromJson(Map<String, dynamic> json) {
    familyDetectionID = json['FamilyDetectionID'] ?? 0;
    detectionStatus = json['DetectionStatus'] ?? '';
    detectionDate = json['DetectionDate'] ?? '';
    classificationSnapshot = json['ClassificationSnapshot'] ?? '';
    priority = json['Priority'] ?? '';
    address = json['Address'] ?? '';
    housingType = json['HousingType'] ?? '';
    housingCondition = json['HousingCondition'] ?? '';
    numberOfChildren = json['NumberOfChildren'] ?? 0;
    totalBalance = json['TotalBalance'];
    familyBookNumber = json['FamilyBookNumber'] ?? 0;
    notes = json['Notes'];
    activatedByUserID = json['ActivatedByUserID'] ?? 0;
    activatedByUserName = json['ActivatedByUserName'] ?? '';
    trusteeName = json['TrusteeName'] ?? '';
    trusteeRelationshipType = json['TrusteeRelationshipType'] ?? '';

    familyMembers = [];
    if (json['FamilyMembers'] != null) {
      for (var element in json['FamilyMembers']) {
        familyMembers.add(FamilyMember.fromJson(element));
      }
    }

    children = [];
    if (json['Children'] != null) {
      for (var element in json['Children']) {
        children.add(Child.fromJson(element));
      }
    }

    familyRejectionReasons = [];
    if (json['FamilyRejectionReasons'] != null) {
      for (var element in json['FamilyRejectionReasons']) {
        familyRejectionReasons.add(element.toString());
      }
    }

    documents = [];
    if (json['Documents'] != null) {
      for (var element in json['Documents']) {
        documents.add(Document.fromJson(element));
      }
    }
  }
}

class FamilyMember {
  late String threePartName;
  late String nationalNumber;
  late String relationshipType;
  late dynamic maritalStatus;
  late String healthStatus;
  late dynamic causeOfDeath;
  late int sponsor;
  late int trustee;

  FamilyMember.fromJson(Map<String, dynamic> json) {
    threePartName = json['ThreePartName'] ?? '';
    nationalNumber = json['NationalNumber'] ?? '';
    relationshipType = json['RelationshipType'] ?? '';
    maritalStatus = json['MaritalStatus'];
    healthStatus = json['HealthStatus'] ?? '';
    causeOfDeath = json['CauseOfDeath'];
    sponsor = json['Sponsor'] ?? 0;
    trustee = json['Trustee'] ?? 0;
  }
}

class Child {
  late String threePartName;
  late String birthDate;
  late int age;
  late String ageText;
  late String educationStatus;
  late String grade;
  late String approvalStatus;
  late List<String> rejectionReasons;

  Child.fromJson(Map<String, dynamic> json) {
    threePartName = json['ThreePartName'] ?? '';
    birthDate = json['BirthDate'] ?? '';
    age = json['Age'] ?? 0;
    ageText = json['AgeText'] ?? '';
    educationStatus = json['EducationStatus'] ?? '';
    grade = json['Grade'] ?? '';
    approvalStatus = json['ApprovalStatus'] ?? '';

    rejectionReasons = [];
    if (json['RejectionReasons'] != null) {
      for (var element in json['RejectionReasons']) {
        rejectionReasons.add(element.toString());
      }
    }
  }
}

class Document {
  late dynamic documentType;
  late String title;
  late String filePath;

  Document.fromJson(Map<String, dynamic> json) {
    documentType = json['DocumentType'];
    title = json['Title'] ?? '';
    filePath = json['FilePath'] ?? '';
  }
}
// إضافة هذه الدوال في الموديل أو في ملف منفصل
extension FamilyMembersExtension on GetCheckListByIDModel {
  // جلب الأم (صلة القرابة تكون "الأم")
  FamilyMember? get mother {
    try {
      return familyMembers.firstWhere(
            (member) => member.relationshipType == 'الأم',
      );
    } catch (e) {
      return null;
    }
  }

  // جلب الأب (صلة القرابة تكون "الأب")
  FamilyMember? get father {
    try {
      return familyMembers.firstWhere(
            (member) => member.relationshipType == 'الأب',
      );
    } catch (e) {
      return null;
    }
  }

  // جلب الوصي (Trustee = 1)
  FamilyMember? get trustee {
    try {
      return familyMembers.firstWhere(
            (member) => member.trustee == 1,
      );
    } catch (e) {
      return null;
    }
  }

  // جلب المعيل (Sponsor = 1)
  FamilyMember? get sponsor {
    try {
      return familyMembers.firstWhere(
            (member) => member.sponsor == 1,
      );
    } catch (e) {
      return null;
    }
  }
}