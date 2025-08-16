import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/ShowOneBookModel.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'ShowOneBookState.dart';

class ShowOneBookCubit extends Cubit<ShowOneBookState> {
  ShowOneBookCubit() : super(ShowOneBookInitialState());

  late ShowOneBookModel showOneBookModel;

  static ShowOneBookCubit get(context) => BlocProvider.of(context);

  void getBookDetails() {
    emit(ShowOneBookLoadingState());

    // استخدام saveThing.bookId و saveThing.token كما في المثال
    DioHelper.getData(
      url: '$ShowOneBookByID/${saveThing.bookId}',
      token: saveThing.token,
      lang: 'ar',
    ).then((value) {
      showOneBookModel = ShowOneBookModel.fromJson(value.data);
      print("✅ Book Title: ${showOneBookModel.book?.title}");
      print("✅ Book Status: ${showOneBookModel.book?.status}");

      emit(ShowOneBookSuccessState(showOneBookModel));
    }).catchError((error) {
      print("❌ Error: ${error.toString()}");
      emit(ShowOneBookErrorState(error.toString()));
    });
  }
}
