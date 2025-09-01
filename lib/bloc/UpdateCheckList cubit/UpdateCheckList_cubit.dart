//
// import 'package:dio/dio.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../Save_thing.dart';
// import '../../models/UpdateCheckList_model.dart';
// import '../../shared/network/end_point.dart';
// import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
// import 'UpdateCheckList_state.dart';
//
// class UpdateCheckListCubit extends Cubit<UpdateCheckListState>{
//
//
//   UpdateCheckListCubit() : super(UpdateCheckListInitialState());
//   static UpdateCheckListCubit get(context)=> BlocProvider.of(context);
//   UpdateCheckListModel? updateCheckListModel;
//
//   void updateCheckList(){
//     emit(UpdateCheckListLoadingState());
//     DioHelper.postData(
//         url: UpdateCheckList +'/${saveThing.FamilyDetectionID}',
//         token: saveThing.token,
//         data: {
//         }
//
//     ).then((value){
//
//       print("response: ${value.data}");
//
//       updateCheckListModel= UpdateCheckListModel.fromJson(value.data);
//
//       emit(UpdateCheckListSuccessState());
//
//
//     }
//     ).catchError((error){
//
//       String errorMessage = 'حدث خطأ غير متوقع';
//
//       if (error is DioError) {
//         final response = error.response;
//
//         if (response != null && response.data is Map) {
//           final data = response.data as Map;
//
//           if (data['message'] != null) {
//             errorMessage = data['message'];
//           } else if (data['error'] != null) {
//             errorMessage = data['error'];
//           }else if (data['details'] != null) {
//             errorMessage = data['details'];
//           }else if (data['errors'] != null && data['errors'] is Map) {
//             // معالجة errors القادمة من السيرفر
//             Map<String, dynamic> errorsMap = data['errors'];
//             List<String> allErrors = [];
//
//             errorsMap.forEach((key, value) {
//               if (value is List) {
//                 allErrors.addAll(value.map((e) => e.toString()));
//               } else {
//                 allErrors.add(value.toString());
//               }
//             });
//
//             // دمج الرسائل في نص واحد
//             errorMessage = allErrors.join(" - ");
//           }
//         } else {
//           errorMessage = 'الرد من السيرفر غير مفهوم';
//         }
//       } else {
//         errorMessage = "الرد من السيرفر غير مفهوم ...!";
//       }
//
//       print("رسالة الخطأ: $errorMessage");
//
//       print(error.toString());
//
//       emit(UpdateCheckListErrorState(errorMessage));
//     }
//     );
//   }
//
//
//
//
//
// }
