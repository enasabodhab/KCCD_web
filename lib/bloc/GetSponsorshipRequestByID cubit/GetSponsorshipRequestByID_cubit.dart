
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetSponsorshipRequestByID_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetSponsorshipRequestByID_state.dart';

class GetSponsorshipRequestByIDCubit extends Cubit<GetSponsorshipRequestByIDState>{
  GetSponsorshipRequestByIDCubit() : super(GetSponsorshipRequestByIDInitialState());
  late  GetSponsorshipRequestByIDModel getSponsorshipRequestByIDModel  ;
  static GetSponsorshipRequestByIDCubit get(context) => BlocProvider.of(context);

  void getSponsorshipRequestByID( {
   SponsorshipRequestByID
}){
    emit(GetSponsorshipRequestByIDLoadingState());
    DioHelper.getData(
      url: GetSponsorshipRequestByID+'/$SponsorshipRequestByID',
      token: saveThing.token,

    ).then(
            (value){
          getSponsorshipRequestByIDModel=GetSponsorshipRequestByIDModel.fromJson(value.data);
          print(getSponsorshipRequestByIDModel.message);




          emit(GetSponsorshipRequestByIDSuccessState());

        }
    ).catchError((error){



      print(error.toString());

      emit(GetSponsorshipRequestByIDErrorState(error));
    }
    );
  }





}