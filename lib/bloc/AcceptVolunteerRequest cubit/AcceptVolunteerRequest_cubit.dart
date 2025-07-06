import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Save_thing.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'AcceptVolunteerRequest_state.dart';
class AcceptVolunteerRequestCubit extends Cubit<AcceptVolunteerRequestState> {
  AcceptVolunteerRequestCubit() : super(AcceptVolunteerRequestInitialState());

  static AcceptVolunteerRequestCubit get(context) => BlocProvider.of(context);

  void acceptVolunteerRequest({
    required List<int> approvedPrograms,
    bool? force,
  }) {
    emit(AcceptVolunteerRequestLoadingState());

    final data = {
      "ApprovedPrograms": approvedPrograms,
      if (force != null) "force": force,
    };

    print("Sending ApprovedPrograms: $approvedPrograms");

    DioHelper.postData(
      url: AcceptVolunteerRequest + '/${saveThing.volunteerRequest_Id}',
      data: jsonEncode(data),
      token: saveThing.token,
    ).then((response) {
      if (response.statusCode == 200) {
        final message = response.data["message"] ?? "تمت العملية بنجاح";
        print('🎉 Response message: $message');

        emit(AcceptVolunteerRequestSuccessState(message));
      }
    }).catchError((error) {
      String errorMessage = 'حدث خطأ غير متوقع';
      String note = '';
      List<String> fullPrograms = [];

      if (error is DioError) {
        final response = error.response;

        if (response != null && response.statusCode == 409) {
          final data = response.data;

          errorMessage = data["message"] ?? "حدث خطأ أثناء قبول الطلب";
          note = data["Note"] ?? "";

          if (data.containsKey("Full_Programs")) {
            fullPrograms = List<String>.from(data["Full_Programs"]);
            print('🟠 Full programs: $fullPrograms');
            print('📝 Note: $note');

            emit(AcceptVolunteerRequestSomeProgramsFullState(
              message: errorMessage,
              fullPrograms: fullPrograms,
              note: note,
            ));
            return;
          } else {
            emit(AcceptVolunteerRequestForceRejectedState(
              message: errorMessage,
              note: note,
            ));
            return;
          }
        } else if (response != null && response.data is Map) {
          final data = response.data;
          if (data["message"] != null) {
            errorMessage = data["message"];
          }
        } else {
          errorMessage = "الرد من السيرفر غير مفهوم.";
        }
      }

      print("💥 Error message: $errorMessage");
      emit(AcceptVolunteerRequestErrorState(errorMessage));
    });
  }
}

// class AcceptVolunteerRequestCubit extends Cubit<AcceptVolunteerRequestState> {
//   AcceptVolunteerRequestCubit() : super(AcceptVolunteerRequestInitialState());
//
//   static AcceptVolunteerRequestCubit get(context) => BlocProvider.of(context);
//
//   Future<void> acceptVolunteerRequest({
//     required List<int> approvedPrograms,
//     bool? force,
//   }) async {
//     emit(AcceptVolunteerRequestLoadingState());
//
//     try {
//       final data = {
//         "ApprovedPrograms": approvedPrograms,
//         if (force != null) "force": force,
//       };
//
//       print("Sending ApprovedPrograms: $approvedPrograms");
//
//       final response = await DioHelper.postData(
//         url: AcceptVolunteerRequest+'/${saveThing.volunteerRequest_Id}', // غيّر حسب مسارك
//         data: jsonEncode(data),
//         token: saveThing.token,
//
//       );
//
//       if (response.statusCode == 200) {
//         print('kkkkkkk'+response.data["message"]);
//
//         emit(AcceptVolunteerRequestSuccessState(response.data["message"]));
//       }
//     } on DioException catch (e) {
//       if (e.response != null && e.response?.statusCode == 409) {
//         final responseData = e.response?.data;
//         final message = responseData["message"] ?? "حدث خطأ";
//         final note = responseData["Note"] ?? "";
//
//         if (responseData.containsKey("Full_Programs")) {
//           final fullPrograms = List<String>.from(responseData["Full_Programs"]);
//           print('mmmmmmmm'+message);
//           print('mmmmmmmm'+note);
//           print('mmmmmmmm'+fullPrograms.toString());
//
//
//
//           emit(AcceptVolunteerRequestSomeProgramsFullState(
//             message: message,
//             fullPrograms: fullPrograms,
//             note: note,
//           ));
//         } else {
//           print('wwww'+message);
//           print('wwww'+note);
//
//           emit(AcceptVolunteerRequestForceRejectedState(
//             message: message,
//             note: note ??'',
//           ));
//         }
//       } else {
//         print('dddddddddddddd'+e.toString());
//         emit(AcceptVolunteerRequestErrorState(e.toString()));
//       }
//     } catch (e) {
//       print('eeeee'+e.toString());
//       emit(AcceptVolunteerRequestErrorState(e.toString()));
//     }
//   }
// }
