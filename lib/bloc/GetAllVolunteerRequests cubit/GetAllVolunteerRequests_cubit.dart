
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
  { status,program_id}
      ){
    emit(GetAllVolunteerRequestsLoadingState());
    DioHelper.getData(
      url: GetAllVolunteerRequests,
      token: saveThing.token,
      qury: {
        'status':status,
        'program_id':program_id

      }

    ).then(
            (value){
          getAllVolunteerRequestsModel=GetAllVolunteerRequestsModel.fromJson(value.data);

          print(value.data);


          emit(GetAllVolunteerRequestsSuccessState());

        }
    ).catchError((error){



      emit(GetAllVolunteerRequestsErrorState(error));
    }
    );
  }





}