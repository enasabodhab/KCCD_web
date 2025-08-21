class AddShopModel {
  late String message;
  late ShopModel shop;

  AddShopModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    shop = ShopModel.fromJson(json['shop'] ?? {});
  }
}

class ShopModel {
  late int id;
  late String shopName;
  late String address;
  late String phoneNumber;
   String? landLineNumber;
  late List<ShopTypeModel> types;

  ShopModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    shopName = json['ShopName'] ?? '';
    address = json['Address'] ?? '';
    phoneNumber = json['PhoneNumber'] ?? '';
    landLineNumber = json['LandLineNumber'] ?? '';

    types = [];
    if (json['Types'] != null && json['Types'] is List) {
      for (var element in json['Types']) {
        types.add(ShopTypeModel.fromJson(element));
      }
    }
  }

}

class ShopTypeModel {
  late int id;
  late String typeName;
  late String createdAt;
  late String updatedAt;

  ShopTypeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    typeName = json['TypeName'] ?? '';
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }


}