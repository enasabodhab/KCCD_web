class GetAllSponsorshipTasksModel {
  late bool success;
  late List<SponsorshipTaskModel> data;
  late String message;

  GetAllSponsorshipTasksModel.fromJson(Map<String, dynamic> json) {
    success = json['success'] ?? false;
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
  late int volunteersCount;
  late String? trusteeName;
  late String? sectorName;
  late String detectionDate;

  SponsorshipTaskModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    status = json['Status'] ?? '';
    dueDate = json['DueDate'] ?? '';
    volunteersCount = json['VolunteersCount'] ?? 0;
    trusteeName = json['TrusteeName'];
    sectorName = json['SectorName'];
    detectionDate = json['DetectionDate'] ?? '';
  }
}