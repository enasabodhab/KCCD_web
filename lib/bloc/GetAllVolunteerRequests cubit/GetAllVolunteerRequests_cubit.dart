
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetAllVolunteerRequests_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetAllVolunteerRequests_state.dart';

class GetAllVolunteerRequestsCubit extends Cubit<GetAllVolunteerRequestsStates>{
  GetAllVolunteerRequestsCubit() : super(GetAllVolunteerRequestsInitialState());
  late  GetAllVolunteerRequestsModel getAllVolunteerRequestsModel  ;
  static GetAllVolunteerRequestsCubit get(context) => BlocProvider.of(context);

  void getAllVolunteerRequests(
  { status}
      ){
    emit(GetAllVolunteerRequestsLoadingState());
    DioHelper.getData(
      url: GetAllVolunteerRequests,
      token: saveThing.token,
      qury: {
        'status':status

      }

    ).then(
            (value){
          getAllVolunteerRequestsModel=GetAllVolunteerRequestsModel.fromJson(value.data);
          // print(AllAdminsModel.admins[0].id);
          // print(AllAdminsModel.admins[0].FullName);



          emit(GetAllVolunteerRequestsSuccessState());

        }
    ).catchError((error){


      print(error.toString());

      emit(GetAllVolunteerRequestsErrorState(error));
    }
    );
  }





}