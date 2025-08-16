class GetAllSectionsModel {
  late bool status;
  late List<SectionDataModel> sections;

  GetAllSectionsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] ?? false;
    sections = [];
    if (json['data'] != null) {
      json['data'].forEach((element) {
        sections.add(SectionDataModel.fromJson(element));
      });
    }
  }
}

class SectionDataModel {
  late int id;
  late String sectionName;
  late String description;
  late int booksCount;
  late String createdAt;
  late String updatedAt;

  SectionDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    sectionName = json['SectionName'] ?? '';
    description = json['description'] ?? '';
    booksCount = json['books_count'] ?? 0;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }
}
