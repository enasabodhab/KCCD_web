class UpdateShopModel {
  late String message;
  late ShopData oldData;
  late ShopData newData;
  late Changes changes;

  UpdateShopModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    oldData = ShopData.fromJson(json['old_data'] ?? {});
    newData = ShopData.fromJson(json['new_data'] ?? {});
    changes = Changes.fromJson(json['changes'] ?? {});
  }
}

class ShopData {
  late int id;
  late String shopName;
  late String address;
  late String phoneNumber;
  late String? landLineNumber; // يمكن أن تكون null
  late List<ShopTypeSimple> types;

  ShopData.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    shopName = json['ShopName'] ?? '';
    address = json['Address'] ?? '';
    phoneNumber = json['PhoneNumber'] ?? '';
    landLineNumber = json['LandLineNumber'];

    types = [];
    if (json['Types'] != null) {
      for (var item in json['Types']) {
        types.add(ShopTypeSimple.fromJson(item));
      }
    }
  }
}

class ShopTypeSimple {
  late int id;
  late String typeName;
  late String? createdAt; // يمكن أن تكون null في old_data
  late String? updatedAt; // يمكن أن تكون null في old_data

  ShopTypeSimple.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    typeName = json['TypeName'] ?? '';
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}

class Changes {
  late bool shopNameChanged;
  late bool addressChanged;
  late bool phoneNumberChanged;
  late bool landLineNumberChanged;
  late bool typesChanged;

  Changes.fromJson(Map<String, dynamic> json) {
    shopNameChanged = json['ShopName_changed'] ?? false;
    addressChanged = json['Address_changed'] ?? false;
    phoneNumberChanged = json['PhoneNumber_changed'] ?? false;
    landLineNumberChanged = json['LandLineNumber_changed'] ?? false;
    typesChanged = json['Types_changed'] ?? false;
  }
}