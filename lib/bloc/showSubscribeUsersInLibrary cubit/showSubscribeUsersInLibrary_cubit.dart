
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/showSubscribeUsersInLibrary%20cubit/showSubscribeUsersInLibrary_state.dart';

import '../../Save_thing.dart';
import '../../models/showSubscribeUsersInLibrary_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';

class showSubscribeUsersInLibraryCubit extends Cubit<showSubscribeUsersInLibraryState>{
  showSubscribeUsersInLibraryCubit() : super(showSubscribeUsersInLibraryInitialState());
  late  showSubscribeUsersInLibraryModel ShowSubscribeUsersInLibraryModel  ;
  static showSubscribeUsersInLibraryCubit get(context) => BlocProvider.of(context);

  void ShowSubscribeUsersInLibrary(){
    emit(showSubscribeUsersInLibraryLoadingState());
    DioHelper.getData(
      url: showSubscribeUsersInLibrary,
      token: saveThing.token,

    ).then(
            (value){
          ShowSubscribeUsersInLibraryModel=showSubscribeUsersInLibraryModel.fromJson(value.data);




          emit(showSubscribeUsersInLibrarySuccessState());

        }
    ).catchError((error){


      print(error.toString());

      emit(showSubscribeUsersInLibraryErrorState(error));
    }
    );
  }





}