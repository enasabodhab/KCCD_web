import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Save_thing.dart';
import '../../models/GetAllSectionsLibraryModel.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'AllSectionsState.dart';
class AllSectionsCubit extends Cubit<AllSectionsState> {
  AllSectionsCubit() : super(AllSectionsInitialState());

  late GetAllSectionsModel allSectionsModel;

  static AllSectionsCubit get(context) => BlocProvider.of(context);

  void getAllSections() {
    emit(AllSectionsLoadingState());
    DioHelper.getData(
      url: GETALLSECTIONS, // ضع رابط الـ endpoint هنا
      token: saveThing.token,
    ).then((value) {
      allSectionsModel = GetAllSectionsModel.fromJson(value.data);
      emit(AllSectionsSuccessState());
    }).catchError((error) {
      print(error.toString());
      emit(AllSectionsErrorState(error.toString()));
    });
  }
}
