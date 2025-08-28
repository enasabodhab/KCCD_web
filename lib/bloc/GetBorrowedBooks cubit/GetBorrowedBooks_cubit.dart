
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/borrowings_admin_borrowed-books_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'GetBorrowedBooks_state.dart';

class GetBorrowedBookCubit extends Cubit<GetBorrowedBookState>{
  GetBorrowedBookCubit() : super(GetBorrowedBookInitialState());
  late  GetBorrowedBooksModel GetBorrowedBookModel  ;
  static GetBorrowedBookCubit get(context) => BlocProvider.of(context);

  void getBorrowedBook( ){
    emit(GetBorrowedBookLoadingState());
    DioHelper.getData(
      url: GetBorrowedBook+'/${saveThing.user_Id}',
      token: saveThing.token,

    ).then(
            (value){
              GetBorrowedBookModel=GetBorrowedBooksModel.fromJson(value.data);
          print(GetBorrowedBookModel.message);




          emit(GetBorrowedBookSuccessState());

        }
    ).catchError((error){



      print(error.toString());

      emit(GetBorrowedBookErrorState(error));
    }
    );
  }





}