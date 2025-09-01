
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/getAllTasks_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'getAllTasks_state.dart';

// class getAllTasksCubit extends Cubit<getAllTasksState>{
//   getAllTasksCubit() : super(getAllTasksInitialState());
//   late  getAllTasksModel GetAllTasksModel  ;
//   static getAllTasksCubit get(context) => BlocProvider.of(context);
//
//   void getAllTasks(
//       { status,program_id}
//       ){
//     emit(getAllTasksLoadingState());
//     DioHelper.getData(
//         url: GetAllTasks,
//         token: saveThing.token,
//         qury: {
//           'status':status,
//           'program_id':program_id
//
//         }
//
//     ).then(
//             (value){
//           GetAllTasksModel=getAllTasksModel.fromJson(value.data);
//
//           print(value.data);
// // print(value.data);
//
//
//           emit(getAllTasksSuccessState());
//
//         }
//     ).catchError((error){
//
//
//
//       emit(getAllTasksErrorState(error));
//     }
//     );
//   }
//
//
//
//
//
// }
class getAllTasksCubit extends Cubit<getAllTasksState>{
  getAllTasksCubit() : super(getAllTasksInitialState());
  late getAllTasksModel GetAllTasksModel;
  static getAllTasksCubit get(context) => BlocProvider.of(context);

  void getAllTasks({String? status, int? program_id}) {
    emit(getAllTasksLoadingState());

    // ⬇️ جديد: بناء query parameters بشكل صحيح
    Map<String, dynamic> queryParams = {};

    if (status != null) {
      queryParams['status'] = status;
    }

    if (program_id != null) {
      queryParams['program_id'] = program_id;
    }

    DioHelper.getData(
        url: GetAllTasks,
        token: saveThing.token,
        qury: queryParams.isNotEmpty ? queryParams : null
    ).then((value) {
      GetAllTasksModel = getAllTasksModel.fromJson(value.data);
      print(value.data);
      emit(getAllTasksSuccessState());
    }).catchError((error) {
      emit(getAllTasksErrorState(error));
    });
  }
}