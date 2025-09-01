class GetSchoolBagsModel {
  late List<SchoolBagData> schoolBags;
  late int totalBags;

  GetSchoolBagsModel.fromJson(Map<String, dynamic> json) {
    totalBags = json['total_bags'] ?? 0;
    schoolBags = [];
    if (json['school_bags'] != null) {
      json['school_bags'].forEach((e) {
        schoolBags.add(SchoolBagData.fromJson(e));
      });
    }
  }
}

class SchoolBagData {
  late int id;
  late String grade;
  late String description;
  late String totalCost;
  late String academicYear;
  late int bagCount;
  late String createdAt;
  late String updatedAt;
  late List<SchoolBagItem> items;

  SchoolBagData.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    grade = json['grade'] ?? '';
    description = json['description'] ?? '';
    totalCost = json['total_cost'] ?? '0';
    academicYear = json['academic_year'] ?? '';
    bagCount = json['bag_count'] ?? 0;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    items = [];
    if (json['items'] != null) {
      json['items'].forEach((e) {
        items.add(SchoolBagItem.fromJson(e));
      });
    }
  }
}

class SchoolBagItem {
  late int id;
  late int schoolBagId;
  late int stationeryItemId;
  late int quantity;
  late String createdAt;
  late String updatedAt;
  late StationeryItem stationeryItem;

  SchoolBagItem.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    schoolBagId = json['school_bag_id'] ?? 0;
    stationeryItemId = json['stationery_item_id'] ?? 0;
    quantity = json['quantity'] ?? 0;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    stationeryItem =
        StationeryItem.fromJson(json['stationery_item'] ?? {});
  }
}

class StationeryItem {
  late int id;
  late String name;
  late String description;
  late String unitPrice;
  late int currentQuantity;
  late int minimumQuantity;
  late bool isActive;
  late String createdAt;
  late String updatedAt;

  StationeryItem.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? '';
    description = json['description'] ?? '';
    unitPrice = json['unit_price'] ?? '0';
    currentQuantity = json['current_quantity'] ?? 0;
    minimumQuantity = json['minimum_quantity'] ?? 0;
    isActive = json['is_active'] ?? false;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }
}
