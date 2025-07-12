
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetJoiningRequestByID_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetJoiningRequestByID_state.dart';

class GetJoiningRequestByIDCubit extends Cubit<GetJoiningRequestByIDStates>{
  GetJoiningRequestByIDCubit() : super(GetJoiningRequestByIDInitialState());
  late  GetJoiningRequestByIDModel getJoiningRequestByIDModel  ;
  static GetJoiningRequestByIDCubit get(context) => BlocProvider.of(context);

  void getJoiningRequestByID(){
    emit(GetJoiningRequestByIDLoadingState());
    DioHelper.getData(
      url: GetJoiningRequestByID+'/${saveThing.volunteerRequest_Id}',
      token: saveThing.token,

    ).then(
            (value){
          getJoiningRequestByIDModel=GetJoiningRequestByIDModel.fromJson(value.data);
          print(value.data);



          emit(GetJoiningRequestByIDSuccessState());

        }
    ).catchError((error){



      print(error.toString());

      emit(GetJoiningRequestByIDErrorState(error));
    }
    );
  }





}