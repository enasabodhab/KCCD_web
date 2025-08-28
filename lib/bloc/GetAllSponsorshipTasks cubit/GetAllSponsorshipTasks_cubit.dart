
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetAllSponsorshipTasks_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetAllSponsorshipTasks_state.dart';

class GetAllSponsorshipTasksCubit extends Cubit<GetAllSponsorshipTasksState>{
  GetAllSponsorshipTasksCubit() : super(GetAllSponsorshipTasksInitialState());
  late  GetAllSponsorshipTasksModel getAllSponsorshipTasksModel  ;
  static GetAllSponsorshipTasksCubit get(context) => BlocProvider.of(context);

  void getAllSponsorshipTasks(
      { status}
      ){
    emit(GetAllSponsorshipTasksLoadingState());
    DioHelper.getData(
        url: GetAllSponsorshipTasks,
        token: saveThing.token,
        qury: {
          'status':status,

        }

    ).then(
            (value){
          getAllSponsorshipTasksModel=GetAllSponsorshipTasksModel.fromJson(value.data);

          print(value.data);
// print(value.data);


          emit(GetAllSponsorshipTasksSuccessState());

        }
    ).catchError((error){



      emit(GetAllSponsorshipTasksErrorState(error));
    }
    );
  }





}