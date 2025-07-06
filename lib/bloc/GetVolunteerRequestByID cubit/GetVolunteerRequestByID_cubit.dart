
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetVolunteerRequestByID_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetVolunteerRequestByID_state.dart';

class GetVolunteerRequestByIDCubit extends Cubit<GetVolunteerRequestByIDStates>{
  GetVolunteerRequestByIDCubit() : super(GetVolunteerRequestByIDInitialState());
  late  GetVolunteerRequestByIDModel VolunteerRequestByIDModel  ;
  static GetVolunteerRequestByIDCubit get(context) => BlocProvider.of(context);

  void getVolunteerRequestByID(){
    emit(GetVolunteerRequestByIDLoadingState());
    DioHelper.getData(
      url: GetVolunteerRequestByID+'/${saveThing.volunteerRequest_Id}',
      token: saveThing.token,

    ).then(
            (value){
          VolunteerRequestByIDModel=GetVolunteerRequestByIDModel.fromJson(value.data);
          print(VolunteerRequestByIDModel.fullName);
          print(VolunteerRequestByIDModel.status);

          // print(AllAdminsModel.admins[0].FullName);



          emit(GetVolunteerRequestByIDSuccessState());

        }
    ).catchError((error){



      print(error.toString());

      emit(GetVolunteerRequestByIDErrorState(error));
    }
    );
  }





}