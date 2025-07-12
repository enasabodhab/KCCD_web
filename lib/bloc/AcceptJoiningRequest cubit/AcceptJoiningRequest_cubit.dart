import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Save_thing.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'AcceptJoiningRequest_state.dart';
class AcceptJoiningRequestCubit extends Cubit<AcceptJoiningRequestState> {
  AcceptJoiningRequestCubit() : super(AcceptJoiningRequestInitialState());

  static AcceptJoiningRequestCubit get(context) => BlocProvider.of(context);

  void acceptJoiningRequest({
    required List<int> AcceptedPrograms,
    bool? force,
  }) {
    emit(AcceptJoiningRequestLoadingState());

    final data = {
      "AcceptedPrograms": AcceptedPrograms,
      if (force != null) "force": force,
    };

    print("Sending ApprovedPrograms: $AcceptedPrograms");

    DioHelper.postData(
      url: AcceptJoiningRequest + '/${saveThing.volunteerRequest_Id}',
      data: jsonEncode(data),
      token: saveThing.token,
    ).then((response) {
      if (response.statusCode == 200) {
        final message = response.data["message"] ?? "تمت العملية بنجاح";
        print('🎉 Response message: $message');

        emit(AcceptJoiningRequestSuccessState(message));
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

            emit(AcceptJoiningRequestSomeProgramsFullState(
              message: errorMessage,
              fullPrograms: fullPrograms,
              note: note,
            ));
            return;
          } else {
            emit(AcceptJoiningRequestForceRejectedState(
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
      emit(AcceptJoiningRequestErrorState(errorMessage));
    });
  }
}

