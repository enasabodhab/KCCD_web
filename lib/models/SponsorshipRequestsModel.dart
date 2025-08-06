class SponsorshipRequestsModel {
  String? sponsorName;
  String? trusteeName;
  int? numberOfChildren;
  String? classification;
  String? totalBalance;
  String? trusteePhoneNumber;

  SponsorshipRequestsModel(
      {this.sponsorName,
        this.trusteeName,
        this.numberOfChildren,
        this.classification,
        this.totalBalance,
        this.trusteePhoneNumber});

  SponsorshipRequestsModel.fromJson(Map<String, dynamic> json) {
    sponsorName = json['SponsorName'];
    trusteeName = json['TrusteeName'];
    numberOfChildren = json['NumberOfChildren'];
    classification = json['Classification'];
    totalBalance = json['TotalBalance'];
    trusteePhoneNumber = json['TrusteePhoneNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SponsorName'] = this.sponsorName;
    data['TrusteeName'] = this.trusteeName;
    data['NumberOfChildren'] = this.numberOfChildren;
    data['Classification'] = this.classification;
    data['TotalBalance'] = this.totalBalance;
    data['TrusteePhoneNumber'] = this.trusteePhoneNumber;
    return data;
  }
}
