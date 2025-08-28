class addItemModel {
  late String message;
  late ItemDataModel item;
  late double totalCost;

  addItemModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    item = ItemDataModel.fromJson(json['item'] ?? {});
    totalCost = (json['total_cost'] ?? 0).toDouble();
  }
}

class ItemDataModel {
  late int id;
  late String name;
  late String description;
  late double unitPrice;
  late int currentQuantity;
  late int minimumQuantity;
  late bool isActive;
  late String updatedAt;
  late String createdAt;

  ItemDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? '';
    description = json['description'] ?? '';
    unitPrice = double.parse(json['unit_price'] ?? '0');
    currentQuantity = json['current_quantity'] ?? 0;
    minimumQuantity = json['minimum_quantity'] ?? 0;
    isActive = json['is_active'] ?? false;
    updatedAt = json['updated_at'] ?? '';
    createdAt = json['created_at'] ?? '';
  }
}