
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetAllCoupons_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetAllCoupons_state.dart';

class GetAllCouponsCubit extends Cubit<GetAllCouponsState>{
  GetAllCouponsCubit() : super(GetAllCouponsInitialState());
  late  GetAllCouponsModel getAllCouponsModel  ;
  static GetAllCouponsCubit get(context) => BlocProvider.of(context);

  void getAllCoupons(
      {  List<String>? couponTypes,
      }
      ){
    emit(GetAllCouponsLoadingState());
    // بناء query parameters بشكل صحيح
    Map<String, dynamic> queryParams = {};

    // إضافة CouponType إذا كانت موجودة
    if (couponTypes != null && couponTypes.isNotEmpty) {
      for (int i = 0; i < couponTypes.length; i++) {
        queryParams['CouponType[$i]'] = couponTypes[i];
      }
    }
    // // بناء query parameters بشكل ديناميكي
    // Map<String, dynamic> queryParams = {};
    //
    // // إضافة CouponType إذا كانت موجودة (بالصيغة البديلة)
    // if (couponTypes != null && couponTypes.isNotEmpty) {
    //   for (int i = 0; i < couponTypes.length; i++) {
    //     queryParams['CouponType[]'] = couponTypes; // قد تحتاج إلى تعديل حسب متطلبات API
    //   }
    // }


    DioHelper.getData(
      url: GetAllCoupons,
      token: saveThing.token,
      qury: queryParams,

    ).then(
            (value){
          getAllCouponsModel=GetAllCouponsModel.fromJson(value.data);

          // print(value.data);


          emit(GetAllCouponsSuccessState());

        }
    ).catchError((error){

      String errorMessage = 'حدث خطأ غير متوقع';

      if (error is DioError) {
        if (error.response != null) {
          errorMessage = error.response?.data['message'] ?? errorMessage;
        } else {
          errorMessage = error.message.toString();
        }
      }

      emit(GetAllCouponsErrorState(errorMessage));
    }
    );
  }





}