class AddCouponModel {
  late String message;
  late CouponModel coupon;

  AddCouponModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    coupon = CouponModel.fromJson(json['coupon'] ?? {});
  }
}

class CouponModel {
  late String couponType;
  late int couponCount;
  late int couponValue;
  late String updatedAt;
  late String createdAt;
  late int id;

  CouponModel.fromJson(Map<String, dynamic> json) {
    couponType = json['CouponType'] ?? '';
    couponCount = json['CouponCount'] ?? 0;
    couponValue = json['CouponValue'] ?? 0;
    updatedAt = json['updated_at'] ?? '';
    createdAt = json['created_at'] ?? '';
    id = json['id'] ?? 0;
  }
}