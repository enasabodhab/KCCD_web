class GetFamilyByIDModel {
  late String message;
  late FamilyDetails family;

  GetFamilyByIDModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    family = FamilyDetails.fromJson(json['family'] ?? {});
  }
}

class FamilyDetails {
  late int id;
  late int sectorId;
  late String address;
  late int numberOfChildren;
  late String housingType;
  late String housingCondition;
  late String classification;
  late String priority;
  late String notes;
  late String totalBalance;
  late String userPhoneNumber;
  late String landLineNumber;
  late String trusteeName;
  late String trusteeRelationshipType;
  late String sponsorName;
  late String sponsorRelationshipType;
  late List<Child> children;
  late List<FamilyDocument> documents;
  late List<FamilyMember> familyMembers;

  FamilyDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    sectorId = json['sector_id'] ?? 0;
    address = json['Address'] ?? '';
    numberOfChildren = json['NumberOfChildren'] ?? 0;
    housingType = json['HousingType'] ?? '';
    housingCondition = json['HousingCondition'] ?? '';
    classification = json['Classification'] ?? '';
    priority = json['Priority'] ?? '';
    notes = json['Notes'] ?? '';
    totalBalance = json['TotalBalance'] ?? '0.00';
    userPhoneNumber = json['UserPhoneNumber'] ?? '';
    landLineNumber = json['LandLineNumber'] ?? '';
    trusteeName = json['TrusteeName'] ?? '';
    trusteeRelationshipType = json['TrusteeRelationshipType'] ?? '';
    sponsorName = json['SponsorName'] ?? '';
    sponsorRelationshipType = json['SponsorRelationshipType'] ?? '';

    // معالجة الأطفال
    children = [];
    if (json['Children'] != null && json['Children'] is List) {
      for (var element in json['Children']) {
        children.add(Child.fromJson(element));
      }
    }

    // معالجة المستندات
    documents = [];
    if (json['Documents'] != null && json['Documents'] is List) {
      for (var element in json['Documents']) {
        documents.add(FamilyDocument.fromJson(element));
      }
    }

    // معالجة أفراد العائلة
    familyMembers = [];
    if (json['FamilyMembers'] != null && json['FamilyMembers'] is List) {
      for (var element in json['FamilyMembers']) {
        familyMembers.add(FamilyMember.fromJson(element));
      }
    }
  }
}

class Child {
  late int id;
  late int familyId;
  late String threePartName;
  late String birthDate;
  late String grade;
  late String gender;
  late String? sponsorshipType;
  late String healthStatus;
  late String educationStatus;
  late String approvalStatus;
  late bool availableForSponsorship;
  late String createdAt;
  late String updatedAt;
  late int age;
  late String ageText;

  Child.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    familyId = json['FamilyID'] ?? 0;
    threePartName = json['ThreePartName'] ?? '';
    birthDate = json['BirthDate'] ?? '';
    grade = json['Grade'] ?? '';
    gender = json['Gender'] ?? '';
    sponsorshipType = json['SponsorshipType'];
    healthStatus = json['HealthStatus'] ?? '';
    educationStatus = json['EducationStatus'] ?? '';
    approvalStatus = json['ApprovalStatus'] ?? '';
    availableForSponsorship = json['AvailableForSponsorship'] ?? false;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    age = json['age'] ?? 0;
    ageText = json['age_text'] ?? '';
  }
}

class FamilyDocument {
  late int id;
  late int familyId;
  late int familySponsorshipRequestId;
  late int familyDetectionId;
  late String title;
  late String type;
  late String file;
  late String createdAt;
  late String updatedAt;
  late String fileUrl;

  FamilyDocument.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    familyId = json['FamilyID'] ?? 0;
    familySponsorshipRequestId = json['FamilySponsorshipRequestID'] ?? 0;
    familyDetectionId = json['FamilyDetectionID'] ?? 0;
    title = json['Title'] ?? '';
    type = json['Type'] ?? '';
    file = json['File'] ?? '';
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    fileUrl = json['file_url'] ?? '';
  }
}

class FamilyMember {
  late int id;
  late int familyId;
  late String relationshipType;
  late String threePartName;
  late String nationalNumber;
  late String? maritalStatus;
  late String healthStatus;
  late String? causeOfDeath;
  late int sponsor;
  late int trustee;
  late String createdAt;
  late String updatedAt;

  FamilyMember.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    familyId = json['FamilyID'] ?? 0;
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
extension FamilyMembersExtension on FamilyDetails {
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