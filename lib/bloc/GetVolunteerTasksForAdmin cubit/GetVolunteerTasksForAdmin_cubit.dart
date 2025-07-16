
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetVolunteerTasksForAdmin_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetVolunteerTasksForAdmin_state.dart';

class GetVolunteerTasksForAdminCubit extends Cubit<GetVolunteerTasksForAdminState>{
  GetVolunteerTasksForAdminCubit() : super(GetVolunteerTasksForAdminInitialState());
  late  GetVolunteerTasksForAdminModel getVolunteerTasksForAdminModel  ;
  static GetVolunteerTasksForAdminCubit get(context) => BlocProvider.of(context);

  void getVolunteerTasksForAdmin(
      ){
    emit(GetVolunteerTasksForAdminLoadingState());
    DioHelper.getData(
        url: GetVolunteerTasksForAdmin+'/${saveThing.volunteerId}',
        token: saveThing.token,


    ).then(
            (value){
          getVolunteerTasksForAdminModel=GetVolunteerTasksForAdminModel.fromJson(value.data);

          // print(value.data);


          emit(GetVolunteerTasksForAdminSuccessState());

        }
    ).catchError((error){



      emit(GetVolunteerTasksForAdminErrorState(error));
    }
    );
  }





}