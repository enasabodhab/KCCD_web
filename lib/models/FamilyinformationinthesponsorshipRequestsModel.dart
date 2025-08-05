class FamilyInformationInTheSponsorshipRequestsModel {
  final String? message;
  final Family? family;

  FamilyInformationInTheSponsorshipRequestsModel({
    this.message,
    this.family,
  });

  factory FamilyInformationInTheSponsorshipRequestsModel.fromJson(Map<String, dynamic> json) {
    try {
      return FamilyInformationInTheSponsorshipRequestsModel(
        message: json['message'] as String?,
        family: json['family'] != null ? Family.fromJson(json['family']) : null,
      );
    } catch (e) {
      print('Error parsing FamilyInformationInTheSponsorshipRequestsModel: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() => {
    'message': message,
    'family': family?.toJson(),
  };
}

class Family {
  final int? id;
  final int? sectorId;
  final String? address;
  final int? numberOfChildren;
  final String? housingType;
  final String? housingCondition;
  final String? classification;
  final dynamic priority;
  final dynamic notes;
  final String? totalBalance;
  final String? userPhoneNumber;
  final String? landLineNumber;
  final String? sponsorName;
  final String? trusteeName;
  final List<dynamic> children;
  final List<dynamic> documents;
  final List<FamilyMember>? familyMembers;

  Family({
    this.id,
    this.sectorId,
    this.address,
    this.numberOfChildren,
    this.housingType,
    this.housingCondition,
    this.classification,
    this.priority,
    this.notes,
    this.totalBalance,
    this.userPhoneNumber,
    this.landLineNumber,
    this.sponsorName,
    this.trusteeName,
    List<dynamic>? children,
    List<dynamic>? documents,
    this.familyMembers,
  })  : children = children ?? [],
        documents = documents ?? [];

  factory Family.fromJson(Map<String, dynamic> json) {
    try {
      return Family(
        id: json['id'] as int?,
        sectorId: json['sector_id'] as int?,
        address: json['Address'] as String?,
        numberOfChildren: json['NumberOfChildren'] as int?,
        housingType: json['HousingType'] as String?,
        housingCondition: json['HousingCondition'] as String?,
        classification: json['Classification'] as String?,
        priority: json['Priority'],
        notes: json['Notes'],
        totalBalance: json['TotalBalance'] as String?,
        userPhoneNumber: json['UserPhoneNumber'] as String?,
        landLineNumber: json['LandLineNumber'] as String?,
        sponsorName: json['SponsorName'] as String?,
        trusteeName: json['TrusteeName'] as String?,
        children: json['Children'] as List<dynamic>?,
        documents: json['Documents'] as List<dynamic>?,
        familyMembers: json['FamilyMembers'] != null
            ? List<FamilyMember>.from(
            json['FamilyMembers'].map((x) => FamilyMember.fromJson(x)))
            : null,
      );
    } catch (e) {
      print('Error parsing Family: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'sector_id': sectorId,
    'Address': address,
    'NumberOfChildren': numberOfChildren,
    'HousingType': housingType,
    'HousingCondition': housingCondition,
    'Classification': classification,
    'Priority': priority,
    'Notes': notes,
    'TotalBalance': totalBalance,
    'UserPhoneNumber': userPhoneNumber,
    'LandLineNumber': landLineNumber,
    'SponsorName': sponsorName,
    'TrusteeName': trusteeName,
    'Children': children,
    'Documents': documents,
    'FamilyMembers': familyMembers?.map((x) => x.toJson()).toList(),
  };
}

class FamilyMember {
  final int? id;
  final int? familyId;
  final String? relationshipType;
  final String? threePartName;
  final String? nationalNumber;
  final String? maritalStatus;
  final String? healthStatus;
  final dynamic causeOfDeath;
  final int? sponsor;
  final int? trustee;
  final String? createdAt;
  final String? updatedAt;

  FamilyMember({
    this.id,
    this.familyId,
    this.relationshipType,
    this.threePartName,
    this.nationalNumber,
    this.maritalStatus,
    this.healthStatus,
    this.causeOfDeath,
    this.sponsor,
    this.trustee,
    this.createdAt,
    this.updatedAt,
  });

  factory FamilyMember.fromJson(Map<String, dynamic> json) {
    try {
      return FamilyMember(
        id: json['id'] as int?,
        familyId: json['FamilyID'] as int?,
        relationshipType: json['RelationshipType'] as String?,
        threePartName: json['ThreePartName'] as String?,
        nationalNumber: json['NationalNumber'] as String?,
        maritalStatus: json['MaritalStatus'] as String?,
        healthStatus: json['HealthStatus'] as String?,
        causeOfDeath: json['CauseOfDeath'],
        sponsor: json['Sponsor'] as int?,
        trustee: json['Trustee'] as int?,
        createdAt: json['created_at'] as String?,
        updatedAt: json['updated_at'] as String?,
      );
    } catch (e) {
      print('Error parsing FamilyMember: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'FamilyID': familyId,
    'RelationshipType': relationshipType,
    'ThreePartName': threePartName,
    'NationalNumber': nationalNumber,
    'MaritalStatus': maritalStatus,
    'HealthStatus': healthStatus,
    'CauseOfDeath': causeOfDeath,
    'Sponsor': sponsor,
    'Trustee': trustee,
    'created_at': createdAt,
    'updated_at': updatedAt,
  };
}