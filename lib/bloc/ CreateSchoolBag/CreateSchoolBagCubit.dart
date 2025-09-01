import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/%20CreateSchoolBag/CreateSchoolBagState.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../screens/Sponsorship Admin/CreateSchoolBagModel.dart';


class CreateSchoolBagCubit extends Cubit<CreateSchoolBagState> {
  CreateSchoolBagCubit() : super(CreateSchoolBagInitialState());

  static CreateSchoolBagCubit get(context) => BlocProvider.of(context);

  CreateSchoolBagModel? createSchoolBagModel;

  void createSchoolBag({
    required String grade,
    required String description,
    required String academicYear,
    required int bagCount,
    required List<Map<String, dynamic>> items,
  }) {
    emit(CreateSchoolBagLoadingState());

    DioHelper.postData(
      url: CREATE_SCHOOL_BAG, // تأكد من إضافة هذا الـ endpoint في ملف end_point.dart
      data: {
        'grade': grade,
        'description': description,
        'academic_year': academicYear,
        'bag_count': bagCount,
        'items': items,
      },
      token: saveThing.token,
    ).then((value) {
      print("response: ${value.data}");

      createSchoolBagModel = CreateSchoolBagModel.fromJson(value.data);
      print(createSchoolBagModel!.message);

      emit(CreateSchoolBagSuccessState(createSchoolBagModel!));
    }).catchError((error) {
      String errorMessage = 'حدث خطأ غير متوقع';

      if (error is DioError) {
        final response = error.response;

        if (response != null && response.data is Map) {
          final data = response.data as Map;

          if (data['message'] != null) {
            errorMessage = data['message'];
          } else if (data['error'] != null) {
            errorMessage = data['error'];
          } else if (data['errors'] != null) {
            // معالجة الأخطاء المختلفة
            if (data['errors'] is Map) {
              final errors = data['errors'] as Map;
              errorMessage = errors.values.first[0] ?? errorMessage;
            }
          }
        } else {
          errorMessage = 'الرد من السيرفر غير مفهوم';
        }
      } else {
        errorMessage = error.toString();
      }

      print("رسالة الخطأ: $errorMessage");
      emit(CreateSchoolBagErrorState(errorMessage));
    });
  }
}