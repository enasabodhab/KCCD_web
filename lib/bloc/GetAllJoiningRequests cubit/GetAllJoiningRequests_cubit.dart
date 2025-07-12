
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetAllJoiningRequests_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetAllJoiningRequests_state.dart';

class GetAllJoiningRequestsCubit extends Cubit<GetAllJoiningRequestsStates>{
  GetAllJoiningRequestsCubit() : super(GetAllJoiningRequestsInitialState());
  late  GetAllJoiningRequestsModel getAllJoiningRequestsModel  ;
  static GetAllJoiningRequestsCubit get(context) => BlocProvider.of(context);

  void getAllJoiningRequests(
      { status,
        program
      }
      ){
    emit(GetAllJoiningRequestsLoadingState());
    DioHelper.getData(
        url: GetAllJoiningRequests,
        token: saveThing.token,
        qury: {
          'status':status,
          'program':program

        }

    ).then(
            (value){
          getAllJoiningRequestsModel=GetAllJoiningRequestsModel.fromJson(value.data);

print(value.data);


          emit(GetAllJoiningRequestsSuccessState());

        }
    ).catchError((error){


      print(error.toString());

      emit(GetAllJoiningRequestsErrorState(error));
    }
    );
  }





}