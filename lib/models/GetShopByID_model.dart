class GetShopByIDModel {
  late int id;
  late String shopName;
  late String address;
  late String status;
  late String phoneNumber;
  late String landLineNumber;
  late List<ShopTypeModel> types;

  GetShopByIDModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    shopName = json['ShopName'] ?? '';
    address = json['Address'] ?? '';
    status = json['Status'] ?? '';
    phoneNumber = json['PhoneNumber'] ?? '';
    landLineNumber = json['LandLineNumber'] ?? 'لا يوجد';

    types = [];
    if (json['Types'] != null) {
      for (var item in json['Types']) {
        types.add(ShopTypeModel.fromJson(item));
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