import 'dart:convert';

class CreateSchoolBagModel {
  late String message;
  SchoolBag? schoolBag;

  CreateSchoolBagModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];

    if (json['school_bag'] != null) {
      schoolBag = SchoolBag.fromJson(json['school_bag']);
    }
  }
}

class SchoolBag {
  late int id;
  late String grade;
  late String description;
  late String totalCost;
  late String academicYear;
  late  int bagCount;
  late String createdAt;
  late String updatedAt;
  late List<BagItem> items;

  SchoolBag.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    grade = json['grade'];
    description = json['description'];
    totalCost = json['total_cost'];
    academicYear = json['academic_year'];
    bagCount =json['bag_count'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];

    items = [];
    if (json['items'] != null) {
      json['items'].forEach((v) {
        items.add(BagItem.fromJson(v));
      });
    }
  }
}

class BagItem {
  late int id;
  late int schoolBagId;
  late int stationeryItemId;
  late int quantity;
  late String createdAt;
  late String updatedAt;
  late StationeryItem stationeryItem;

  BagItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    schoolBagId = json['school_bag_id'];
    stationeryItemId = json['stationery_item_id'];
    quantity = json['quantity'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    stationeryItem = StationeryItem.fromJson(json['stationery_item']);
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
    id = json['id'];
    name = json['name'];
    description = json['description'];
    unitPrice = json['unit_price'];
    currentQuantity = json['current_quantity'];
    minimumQuantity = json['minimum_quantity'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}