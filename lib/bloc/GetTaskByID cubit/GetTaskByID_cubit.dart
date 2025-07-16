
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetTaskByID_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetTaskByID_state.dart';

class GetTaskByIDCubit extends Cubit<GetTaskByIDState>{
  GetTaskByIDCubit() : super(GetTaskByIDInitialState());
  late  GetTaskByIDModel getTaskByIDModel  ;
  static GetTaskByIDCubit get(context) => BlocProvider.of(context);

  void getTaskByID(){
    emit(GetTaskByIDLoadingState());
    DioHelper.getData(
      url: GetTaskByID+'/${saveThing.task_Id}',
      token: saveThing.token,

    ).then(
            (value){
          getTaskByIDModel=GetTaskByIDModel.fromJson(value.data);


          print('GetTaskByID : ${value.data}');



          emit(GetTaskByIDSuccessState());

        }
    ).catchError((error){



      print(error.toString());

      emit(GetTaskByIDErrorState(error));
    }
    );
  }





}