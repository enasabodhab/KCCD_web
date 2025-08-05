// lib/modules/families/cubit/get_all_families_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/network/end_point.dart';
import '../../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import '../../../Save_thing.dart';
import '../../models/SponsorshipRequestsModel.dart';
import 'GetAllFamiliesStates.dart';

class GetAllFamiliesCubit extends Cubit<GetAllFamiliesStates> {
  GetAllFamiliesCubit() : super(GetAllFamiliesInitialState());

  static GetAllFamiliesCubit get(context) => BlocProvider.of(context);

  List<SponsorshipRequestsModel> familiesList = [];

  void getAllFamilies({required String classification}) {
    emit(GetAllFamiliesLoadingState());

    DioHelper.getData(
      url: GetAllFamilies, // ضع قيمة `GetAllFamilies` في ملف end_point.dart
      token: saveThing.token,
      qury: {
        'Classification': classification,
      },
    ).then((value) {
      familiesList = (value.data as List)
          .map((e) => SponsorshipRequestsModel.fromJson(e))
          .toList();

      emit(GetAllFamiliesSuccessState());
    }).catchError((error) {
      emit(GetAllFamiliesErrorState(error.toString()));
    });
  }
}
