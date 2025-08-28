class getStationeryItemsModel {
  late List<ItemDataModel> items;
  late int totalItems;

  getStationeryItemsModel.fromJson(Map<String, dynamic> json) {
    totalItems = json['total_items'] ?? 0;

    items = [];
    for (var element in json['items']) {
      items.add(ItemDataModel.fromJson(element));
    }
  }
}

class ItemDataModel {
  late int id;
  late String name;
  late String description;
  late double unitPrice;
  late int currentQuantity;
  late int minimumQuantity;
  late String status;

  ItemDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? '';
    description = json['description'] ?? '';
    unitPrice = (json['unit_price'] ?? 0).toDouble();
    currentQuantity = json['current_quantity'] ?? 0;
    minimumQuantity = json['minimum_quantity'] ?? 0;
    status = json['status'] ?? '';
  }
}