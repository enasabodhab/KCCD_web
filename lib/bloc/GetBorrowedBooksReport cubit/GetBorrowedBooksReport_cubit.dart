
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/borrowings_all_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetBorrowedBooksReport_state.dart';

class GetBorrowedBooksReportCubit extends Cubit<GetBorrowedBooksReportState>{
  GetBorrowedBooksReportCubit() : super(GetBorrowedBooksReportInitialState());
  late  GetBorrowedBooksReportModel getBorrowedBooksReportModel  ;
  static GetBorrowedBooksReportCubit get(context) => BlocProvider.of(context);

  void getBorrowedBooksReport( ){
    emit(GetBorrowedBooksReportLoadingState());
    DioHelper.getData(
      url: GetBorrowedBooksReport,
      token: saveThing.token,

    ).then(
            (value){
          getBorrowedBooksReportModel=GetBorrowedBooksReportModel.fromJson(value.data);
          print(getBorrowedBooksReportModel.status);




          emit(GetBorrowedBooksReportSuccessState());

        }
    ).catchError((error){



      print(error.toString());

      emit(GetBorrowedBooksReportErrorState(error));
    }
    );
  }





}