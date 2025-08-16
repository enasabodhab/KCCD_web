
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetAllSponsorshipRequests_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetAllSponsorshipRequests_state.dart';

class GetAllSponsorshipRequestsCubit extends Cubit<GetAllSponsorshipRequestsState>{
  GetAllSponsorshipRequestsCubit() : super(GetAllSponsorshipRequestsInitialState());
  late  GetAllSponsorshipRequestsModel getAllSponsorshipRequestsModel  ;
  static GetAllSponsorshipRequestsCubit get(context) => BlocProvider.of(context);

  void getAllSponsorshipRequests(
      { status }
      ){
    emit(GetAllSponsorshipRequestsLoadingState());
    DioHelper.getData(
        url: GetAllSponsorshipRequests,
        token: saveThing.token,
        qury: {
          'Status':status,

        }

    ).then(
            (value){
          getAllSponsorshipRequestsModel=GetAllSponsorshipRequestsModel.fromJson(value.data);

          // print(value.data);


          emit(GetAllSponsorshipRequestsSuccessState());

        }
    ).catchError((error) {
      if (error is DioException) {
        final serverMessage = error.response?.data.toString();
        emit(GetAllSponsorshipRequestsErrorState(
          serverMessage ?? error.message ?? 'حدث خطأ أثناء الاتصال بالخادم',
        ));
      } else {
        emit(GetAllSponsorshipRequestsErrorState(error.toString()));
      }
    });


    // .catchError((error){
    //
    //
    //
    //   emit(GetAllSponsorshipRequestsErrorState(error));
    // }
    // );
  }





}