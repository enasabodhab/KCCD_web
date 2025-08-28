class updateItemQuantityModel {
  late String message;
  late ItemData item;
  late int quantityChange;
  late double totalCost;

  updateItemQuantityModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    item = ItemData.fromJson(json['item'] ?? {});
    quantityChange = json['quantity_change'] ?? 0;
    totalCost = (json['total_cost'] ?? 0).toDouble();
  }
}

class ItemData {
  late int id;
  late String name;
  late String description;
  late double unitPrice;
  late int currentQuantity;
  late int minimumQuantity;
  late bool isActive;
  late String createdAt;
  late String updatedAt;

  ItemData.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? '';
    description = json['description'] ?? '';
    unitPrice = double.parse(json['unit_price'] ?? '0');
    currentQuantity = json['current_quantity'] ?? 0;
    minimumQuantity = json['minimum_quantity'] ?? 0;
    isActive = json['is_active'] ?? false;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }
}