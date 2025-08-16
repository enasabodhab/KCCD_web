class AddSectionModel {
  late bool status;
  late String message;
  SectionData? data;

  AddSectionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? SectionData.fromJson(json['data']) : null;
  }
}

class SectionData {
  late int id;
  late String SectionName;
  late String description;
  late int booksCount;
  late String createdAt;
  late String updatedAt;

  SectionData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    SectionName = json['SectionName'];
    description = json['description'];
    booksCount = json['books_count'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}
