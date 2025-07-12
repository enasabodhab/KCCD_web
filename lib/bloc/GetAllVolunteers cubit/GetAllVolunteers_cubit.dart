
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetAllVolunteers_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetAllVolunteers_state.dart';

class GetAllVolunteersCubit extends Cubit<GetAllVolunteersStates>{
  GetAllVolunteersCubit() : super(GetAllVolunteersInitialState());
  late  GetAllVolunteersModel getAllVolunteersModel  ;
  static GetAllVolunteersCubit get(context) => BlocProvider.of(context);

  void getAllVolunteers(
      { status,program_id}
      ){
    emit(GetAllVolunteersLoadingState());
    DioHelper.getData(
        url: GetAllVolunteers,
        token: saveThing.token,
        qury: {
          'status':status,
          'program_id':program_id

        }

    ).then(
            (value){
          getAllVolunteersModel=GetAllVolunteersModel.fromJson(value.data);

          // print(value.data);


          emit(GetAllVolunteersSuccessState());

        }
    ).catchError((error){



      emit(GetAllVolunteersErrorState(error));
    }
    );
  }





}