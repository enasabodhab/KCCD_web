class GetAllCouponsModel {
  late int count;
  late List<CouponModel> coupons;

  GetAllCouponsModel.fromJson(Map<String, dynamic> json) {
    count = json['count'] ?? 0;
    coupons = [];

    if (json['data'] != null && json['data'] is List) {
      for (var item in json['data']) {
        coupons.add(CouponModel.fromJson(item));
      }
    }
  }
}

class CouponModel {
  late int id;
  late String couponType;
  late int couponCount;
  late int couponValue;
  late String createdAt;
  late String updatedAt;

  CouponModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    couponType = json['CouponType'] ?? '';
    couponCount = json['CouponCount'] ?? 0;
    couponValue = json['CouponValue'] ?? 0;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }
}