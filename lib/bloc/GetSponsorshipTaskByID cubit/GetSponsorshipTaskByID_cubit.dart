
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetSponsorshipTaskByID_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetSponsorshipTaskByID_state.dart';

class GetSponsorshipTaskByIDCubit extends Cubit<GetSponsorshipTaskByIDState>{
  GetSponsorshipTaskByIDCubit() : super(GetSponsorshipTaskByIDInitialState());
  late GetSponsorshipTaskByIDModel getSponsorshipTaskByIDModel  ;
  static GetSponsorshipTaskByIDCubit get(context) => BlocProvider.of(context);

  void getTaskByID(){
    emit(GetSponsorshipTaskByIDLoadingState());
    DioHelper.getData(
      url: GetSponsorshipTaskByID+'/${saveThing.sponsorshipTask_Id}',
      token: saveThing.token,

    ).then(
            (value){
          getSponsorshipTaskByIDModel=GetSponsorshipTaskByIDModel.fromJson(value.data);


          print('GetTaskByID : ${value.data}');



          emit(GetSponsorshipTaskByIDSuccessState());

        }
    ).catchError((error){



      print(error.toString());

      emit(GetSponsorshipTaskByIDErrorState(error));
    }
    );
  }





}