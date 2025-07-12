
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetVolunteerByID_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetVolunteerByID_state.dart';

class GetVolunteerByIDCubit extends Cubit<GetVolunteerByIDStates>{
  GetVolunteerByIDCubit() : super(GetVolunteerByIDInitialState());
  late  GetVolunteerByIDModel getVolunteerByIDModel  ;
  static GetVolunteerByIDCubit get(context) => BlocProvider.of(context);

  void getVolunteerByID(){
    emit(GetVolunteerByIDLoadingState());
    DioHelper.getData(
      url: GetVolunteerByID+'/${saveThing.volunteerId}',
      token: saveThing.token,

    ).then(
            (value){
          getVolunteerByIDModel=GetVolunteerByIDModel.fromJson(value.data);
          print(getVolunteerByIDModel.fullName);
          print(getVolunteerByIDModel.status);




          emit(GetVolunteerByIDSuccessState());

        }
    ).catchError((error){



      print(error.toString());

      emit(GetVolunteerByIDErrorState(error));
    }
    );
  }





}