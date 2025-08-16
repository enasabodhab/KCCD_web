class GetAllSponsorshipRequestsModel {
  late int count;
  late List<SponsorshipRequestModel> requests;

  GetAllSponsorshipRequestsModel.fromJson(Map<String, dynamic> json) {
    count = json['NumberOfResults'] ?? 0;
    requests = [];

    if (json['data'] != null) {
      for (var item in json['data']) {
        requests.add(SponsorshipRequestModel.fromJson(item));
      }
    }
  }
}
class SponsorshipRequestModel {
  late int requestID;
  late int userID;
  late String trusteeName;
  late String trusteeRelationshipType;
  late String sponsorName;
  late String sponsorRelationshipType;
  late int numberOfChildren;
  late String status;
  late int sectorID;
  late String trusteePhoneNumber;

  SponsorshipRequestModel.fromJson(Map<String, dynamic> json) {
    requestID = json['RequestID'] ?? 0;
    userID = json['UserID'] ?? 0;
    trusteeName = json['TrusteeName'] ?? '';
    trusteeRelationshipType = json['TrusteeRelationshipType'] ?? '';
    sponsorName = json['SponsorName'] ?? '';
    sponsorRelationshipType = json['SponsorRelationshipType'] ?? '';
    numberOfChildren = json['NumberOfChildren'] ?? 0;
    status = json['Status'] ?? '';
    sectorID = json['SectorID'] ?? 0;
    trusteePhoneNumber = json['TrusteePhoneNumber'] ?? '';
  }
}
