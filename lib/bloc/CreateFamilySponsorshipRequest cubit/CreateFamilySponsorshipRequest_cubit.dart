import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/CreateFamilySponsorshipRequest_model.dart';
import 'CreateFamilySponsorshipRequest_state.dart';

class CreateFamilySponsorshipRequestCubit extends Cubit<CreateFamilySponsorshipRequestState>{


  CreateFamilySponsorshipRequestCubit() : super(CreateFamilySponsorshipRequestInitialState());
  static CreateFamilySponsorshipRequestCubit get(context)=> BlocProvider.of(context);
  CreateFamilySponsorshipRequestModel? createFamilySponsorshipRequestModel;



  void createFamilySponsorshipRequest({
    required int userId,
    required int numberOfChildren,
    // required int FamilyBookNumber,

    required int sectorId,
    required String landLineNumber,
    required String address,
    required String housingCondition,
    required String housingType,
    required List<Map<String, dynamic>> familyMembers,
  }) {
    emit(CreateFamilySponsorshipRequestLodingState());

    Map<String, dynamic> requestData = {
      "UserID": userId,
      // "FamilyBookNumber": FamilyBookNumber,

      "NumberOfChildren": numberOfChildren,
      "SectorID": sectorId,
      "LandLineNumber": landLineNumber,
      "Address": address,
      "HousingCondition": housingCondition,
      "HousingType": housingType,
      "family_members":  familyMembers.map((member) => {
        "RelationshipType": member["Relation"],
        "ThreePartName": member["Name"],
        "Trustee": member["Trustee"],
        "Sponsor": member["Sponsor"],
        "NationalNumber": member["NationalID"],
        "MaritalStatus": member["MaritalStatus"],
        "HealthStatus": member["HealthStatus"],
        "CauseOfDeath": member["CauseOfDeath"], // يمكن تعديله إذا كان هناك حقل للسبب
      }).toList(),
    };

    DioHelper.postData(
      url: CreateFamilySponsorshipRequest,
      data: requestData,
      token: saveThing.token,
    ).then((value) {
      print("response: ${value.data}");

      createFamilySponsorshipRequestModel = CreateFamilySponsorshipRequestModel.fromJson(value.data);
      print(createFamilySponsorshipRequestModel!.message);

      emit(CreateFamilySponsorshipRequestSuccessState(createFamilySponsorshipRequestModel!));
    }).catchError((error) {
      // String errorMessage = 'حدث خطأ غير متوقع';
      //
      // if (error is DioError) {
      //   final response = error.response;
      //
      //   if (response != null && response.data is Map) {
      //     final data = response.data as Map;
      //
      //     if (data['message'] != null) {
      //       errorMessage = data['message'];
      //     } else if (data['error'] != null) {
      //       errorMessage = data['error'];
      //     }
      //   } else {
      //     errorMessage = 'الرد من السيرفر غير مفهوم';
      //   }
      // } else {
      //   errorMessage = "الرد من السيرفر غير مفهوم ...!";
      // }
      //
      // print("رسالة الخطأ: ${error.toString()}");
      // emit(CreateFamilySponsorshipRequestErrorState(error.toString()));
      String errorMessage = "حدث خطأ أثناء إرسال البيانات";

      if (error is DioError && error.response != null) {
        final response = error.response!;
        final responseData = response.data;

        // الحالة الأولى: خطأ تحقق (422) مع `errors` (أرقام وطنية مكررة)
        if (response.statusCode == 422 && responseData['errors'] != null) {
          errorMessage = _parseValidationErrors(responseData['errors']);
        }
        // الحالة الثانية: خطأ تحقق (422) مع `error` (عائلة مسجلة مسبقًا)
        else if (response.statusCode == 422 && responseData['error'] != null) {
          errorMessage = responseData['error']; // "هذا المستخدم لديه عائلة مسجلة بالفعل."
        }
        // حالات أخرى (مثل 500, 404, إلخ)
        else if (responseData['message'] != null) {
          errorMessage = responseData['message'];
        }
      }

      emit(CreateFamilySponsorshipRequestErrorState(errorMessage));
    });
  }



  // دالة لتحويل أخطاء التحقق إلى رسالة مفهومة
  String _parseValidationErrors(Map<String, dynamic> errors) {
    final errorMessages = <String>[];

    errors.forEach((field, messages) {
      if (messages is List) {
        errorMessages.addAll(messages.cast<String>());
      } else if (messages is String) {
        errorMessages.add(messages);
      }
    });

    return errorMessages.join('\n');
  }
}
// void createFamilySponsorshipRequest(){
//   emit(CreateFamilySponsorshipRequestLodingState());
//
//   DioHelper.postData(
//     url: CreateFamilySponsorshipRequest,
//     data:{
//
//
//     } ,
//     token: saveThing.token,
//   ).then((value){
//     // print(value.data);
//     print("response: ${value.data}");
//
//
//     createFamilySponsorshipRequestModel= CreateFamilySponsorshipRequestModel.fromJson(value.data);
//     print(createFamilySponsorshipRequestModel!.message);
//
//     emit(CreateFamilySponsorshipRequestSuccessState(createFamilySponsorshipRequestModel!));
//   })
//       .catchError((error){
//
//
//     String errorMessage = 'حدث خطأ غير متوقع';
//
//     if (error is DioError) {
//       final response = error.response;
//
//       if (response != null && response.data is Map) {
//         final data = response.data as Map;
//
//         if (data['message'] != null) {
//           errorMessage = data['message'];
//         } else if (data['error'] != null) {
//           errorMessage = data['error'];
//         }
//       } else {
//         errorMessage = 'الرد من السيرفر غير مفهوم';
//       }
//     } else {
//       errorMessage = "الرد من السيرفر غير مفهوم ...!";
//     }
//
//     print("رسالة الخطأ: $errorMessage");
//     print("رسالة الخطأ: $errorMessage");
//     print("رسالة الخطأ: $errorMessage");
//
//
//     emit(CreateFamilySponsorshipRequestErrorState(errorMessage));
//   });
//
// }