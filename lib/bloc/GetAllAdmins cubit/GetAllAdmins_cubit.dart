
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetAllAdmins_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetAllAdmins_state.dart';

class AllAdminsCubit extends Cubit<AllAdminsStates>{
  AllAdminsCubit() : super(AllAdminsInitialState());
  late  GetAllAdminsModel AllAdminsModel  ;
  static AllAdminsCubit get(context) => BlocProvider.of(context);

  void getAllAdmins(){
    emit(AllAdminsLoadingState());
    DioHelper.getData(
      url: GETALLADMIN,
      token: saveThing.token,

    ).then(
            (value){
          AllAdminsModel=GetAllAdminsModel.fromJson(value.data);
          // print(AllAdminsModel.admins[0].id);
          // print(AllAdminsModel.admins[0].FullName);



          emit(AllAdminsSuccessState());

        }
    ).catchError((error){


      print(error.toString());

      emit(AllAdminsErrorState(error));
    }
    );
  }





}