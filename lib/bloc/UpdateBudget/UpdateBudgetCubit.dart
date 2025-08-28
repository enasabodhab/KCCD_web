// cubit/update_budget_cubit.dart

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../Save_thing.dart';
import '../../models/UpdateBudgetModel.dart';
import 'UpdateBudgetState.dart';


class UpdateBudgetCubit extends Cubit<UpdateBudgetState> {
  UpdateBudgetCubit() : super(UpdateBudgetInitialState());

  static UpdateBudgetCubit get(context) => BlocProvider.of(context);

  UpdateBudgetModel? updateBudgetModel;

  void updateBudget({
    required int budgetId,
    required int budget,
    required double externalBudget,
    required double stationeryBudget,
    required double couponBudget,
    required double otherBudget,
  }) {
    emit(UpdateBudgetLoadingState());

    DioHelper.patchData(
      url: 'updateBudgetAmount/$budgetId',
      data: {
        "budget": budget,
        "externalBudget": externalBudget,
        "stationeryBudget": stationeryBudget,
        "couponBudget": couponBudget,
        "otherBudget": otherBudget,
      },
      token: saveThing.token,
    ).then((value) {
      print("response: ${value.data}");

      updateBudgetModel = UpdateBudgetModel.fromJson(value.data);
      print(updateBudgetModel!.message);

      emit(UpdateBudgetSuccessState(updateBudgetModel!));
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
            if (data['errors']['budget'] != null) {
              errorMessage = data['errors']['budget'][0];
            } else if (data['errors']['externalBudget'] != null) {
              errorMessage = data['errors']['externalBudget'][0];
            } else if (data['errors']['stationeryBudget'] != null) {
              errorMessage = data['errors']['stationeryBudget'][0];
            } else if (data['errors']['couponBudget'] != null) {
              errorMessage = data['errors']['couponBudget'][0];
            } else if (data['errors']['otherBudget'] != null) {
              errorMessage = data['errors']['otherBudget'][0];
            }
          }
        } else {
          errorMessage = 'الرد من السيرفر غير مفهوم';
        }
      } else {
        errorMessage = error.toString();
      }

      print("رسالة الخطأ: $errorMessage");
      emit(UpdateBudgetErrorState(errorMessage));
    });
  }
}