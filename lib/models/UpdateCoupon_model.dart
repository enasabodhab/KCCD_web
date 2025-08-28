class UpdateCouponModel {
  late String message;
  late CouponData oldData;
  late CouponData newData;

  UpdateCouponModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    oldData = CouponData.fromJson(json['old_data'] ?? {});
    newData = CouponData.fromJson(json['new_data'] ?? {});
  }
}

class CouponData {
  late String couponType;
  late int couponCount;
  late int couponValue;
  late int? id; // يمكن أن يكون null في old_data
  late String? createdAt; // يمكن أن يكون null في old_data
  late String? updatedAt; // يمكن أن يكون null في old_data

  CouponData.fromJson(Map<String, dynamic> json) {
    couponType = json['CouponType'] ?? '';
    couponCount = json['CouponCount'] ?? 0;
    couponValue = json['CouponValue'] ?? 0;
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}