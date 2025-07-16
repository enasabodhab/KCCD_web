
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetMyCreatedTasks_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetMyCreatedTasks_state.dart';

class GetMyCreatedTasksCubit extends Cubit<GetMyCreatedTasksStates>{
  GetMyCreatedTasksCubit() : super(GetMyCreatedTasksInitialState());
  late  GetMyCreatedTasksModel getMyCreatedTasksModel  ;
  static GetMyCreatedTasksCubit get(context) => BlocProvider.of(context);

  void getMyCreatedTasks(
      { status}
      ){
    emit(GetMyCreatedTasksLoadingState());
    DioHelper.getData(
        url: GetMyCreatedTasks,
        token: saveThing.token,
        qury: {
          'status':status,

        }

    ).then(
            (value){
          getMyCreatedTasksModel=GetMyCreatedTasksModel.fromJson(value.data);

<<<<<<< HEAD
           print(value.data);
=======
           // print(value.data);
>>>>>>> 64c70390a47dfa595922d84989e98bb3861740b9


          emit(GetMyCreatedTasksSuccessState());

        }
    ).catchError((error){



      emit(GetMyCreatedTasksErrorState(error));
    }
    );
  }





}