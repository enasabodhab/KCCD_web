
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/SearchByNameOrNumber_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'SearchByNameOrNumber_state.dart';

class SearchByNameOrNumberCubit extends Cubit<SearchByNameOrNumberState>{
  SearchByNameOrNumberCubit() : super(SearchByNameOrNumberInitialState());
  late  SearchByNameOrNumberModel searchByNameOrNumberModel  ;
  static SearchByNameOrNumberCubit get(context) => BlocProvider.of(context);

  void searchByNameOrNumber({query}){
    emit(SearchByNameOrNumberLoadingState());
    DioHelper.getData(
      url: SearchByNameOrNumber,
      token: saveThing.token,
      qury: {
        'query':query,
      }

    ).then(
            (value){
          searchByNameOrNumberModel=SearchByNameOrNumberModel.fromJson(value.data);
          // print(value.data);



          emit(SearchByNameOrNumberSuccessState());

        }
    ).catchError((error){



      print(error.toString());
      String errorMessage = 'حدث خطأ غير متوقع';

      if (error is DioError) {
        final response = error.response;

        if (response != null && response.data is Map) {
          final data = response.data as Map;

          if (data['message'] != null) {
            errorMessage = data['message'];
          } else if (data['error'] != null) {
            errorMessage = data['error'];
          }
        } else {
          errorMessage = 'الرد من السيرفر غير مفهوم';
        }
      } else {
        errorMessage = "الرد من السيرفر غير مفهوم ...!";
      }


      emit(SearchByNameOrNumberErrorState(errorMessage));
    }
    );
  }





}