
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/GetProgrambyID_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetProgrambyID_state.dart';

class GetProgrambyIDCubit extends Cubit<GetProgrambyIDStates>{
  GetProgrambyIDCubit() : super(GetProgrambyIDInitialState());
  late  GetProgrambyIDModel programbyIDModel  ;
  static GetProgrambyIDCubit get(context) => BlocProvider.of(context);

  void getProgrambyID(){
    emit(GetProgrambyIDLoadingState());
    DioHelper.getData(
      url: GETPROGRAMBYID+'/${saveThing.program_Id}',
      token: saveThing.token,

    ).then(
            (value){
          programbyIDModel=GetProgrambyIDModel.fromJson(value.data);
          print(programbyIDModel.data.id);
          print(programbyIDModel.data.ProgramName);

          // print(AllAdminsModel.admins[0].FullName);



          emit(GetProgrambyIDSuccessState());

        }
    ).catchError((error){



      print(error.toString());

      emit(GetProgrambyIDErrorState(error));
    }
    );
  }





}