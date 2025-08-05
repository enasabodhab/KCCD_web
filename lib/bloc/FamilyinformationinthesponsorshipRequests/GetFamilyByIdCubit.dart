// cubit/get_family_by_id_cubit.dart

import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:dio/dio.dart';
import '../../Save_thing.dart';
import '../../models/FamilyinformationinthesponsorshipRequestsModel.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import '../../shared/network/end_point.dart';
import 'GetFamilyByIdState.dart';


class GetFamilyByIdCubit extends Cubit<GetFamilyByIdState> {
  GetFamilyByIdCubit() : super(GetFamilyByIdInitial());

  static GetFamilyByIdCubit get(context) => BlocProvider.of(context);

  FamilyInformationInTheSponsorshipRequestsModel? familyData;
  Future<void> fetchFamilyById(int id) async {
    emit(GetFamilyByIdLoading());
    try {
      final response = await DioHelper.getData(
        url: '$GetFamilyByID/$id',
        token: saveThing.token,
      );


      dynamic responseData = response.data;
      if (responseData is String) {
        responseData = jsonDecode(responseData); // تحويل String إلى Map
      }

      if (response.statusCode == 200) {
        // طباعة البيانات المستلمة للتحقق
        print("Data received: $responseData");

        // تحويل البيانات إلى الموديل
        familyData = FamilyInformationInTheSponsorshipRequestsModel.fromJson(responseData);
        emit(GetFamilyByIdSuccess(familyData!));
      } else {
        emit(GetFamilyByIdError("فشل في جلب البيانات: ${response.statusCode}"));
      }
    } on DioException catch (e) {
      emit(GetFamilyByIdError("خطأ في الاتصال: ${e.message}"));
    } catch (e) {
      emit(GetFamilyByIdError("خطأ في تحويل البيانات: $e"));
    }
  }

}
