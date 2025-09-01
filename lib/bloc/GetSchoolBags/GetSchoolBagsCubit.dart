import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/GetSchoolBagsModel.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import '../../Save_thing.dart';
import 'GetSchoolBagsState.dart';

class GetSchoolBagsCubit extends Cubit<GetSchoolBagsState> {
  GetSchoolBagsCubit() : super(GetSchoolBagsInitialState());

  static GetSchoolBagsCubit get(context) => BlocProvider.of(context);

  GetSchoolBagsModel? getSchoolBagsModel;

  void getSchoolBags() {
    emit(GetSchoolBagsLoadingState());

    DioHelper.getData(
      url: GETSCHOOLBAGS, // لازم تعرفه بملف end_point.dart
      token: saveThing.token,
    ).then((value) {
      getSchoolBagsModel = GetSchoolBagsModel.fromJson(value.data);
      emit(GetSchoolBagsSuccessState());
    }).catchError((error) {
      print(error.toString());
      emit(GetSchoolBagsErrorState(error.toString()));
    });
  }
}
