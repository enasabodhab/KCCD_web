
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetAllShops_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetAllShops_state.dart';

class GetAllShopsCubit extends Cubit<GetAllShopsState>{
  GetAllShopsCubit() : super(GetAllShopsInitialState());
  late  GetAllShopsModel getAllShopsModel  ;
  static GetAllShopsCubit get(context) => BlocProvider.of(context);

  void getAllShops(
      {  List<int>? typeIds,  // قائمة بمعرفات الأنواع
        String? status, }
      ){
    emit(GetAllShopsLoadingState());

    // بناء query parameters بشكل ديناميكي
    Map<String, dynamic> queryParams = {};

    // إضافة type_ids إذا كانت موجودة
    if (typeIds != null && typeIds.isNotEmpty) {
      for (int i = 0; i < typeIds.length; i++) {
        queryParams['type_ids[$i]'] = typeIds[i];
      }
    }

    // إضافة status إذا كان موجوداً
    if (status != null && status.isNotEmpty) {
      queryParams['status'] = status;
    }

    DioHelper.getData(
        url: GetAllShops,
        token: saveThing.token,
        qury: queryParams,

    ).then(
            (value){
          getAllShopsModel=GetAllShopsModel.fromJson(value.data);

          // print(value.data);


          emit(GetAllShopsSuccessState());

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

      emit(GetAllShopsErrorState(errorMessage));
    }
    );
  }





}