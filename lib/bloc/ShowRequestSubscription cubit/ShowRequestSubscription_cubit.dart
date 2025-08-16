
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../models/subscription_requests_model.dart';
import '../../shared/network/end_point.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'ShowRequestSubscription_state.dart';

class ShowRequestSubscriptionCubit extends Cubit<ShowRequestSubscriptionState>{
  ShowRequestSubscriptionCubit() : super(ShowRequestSubscriptionInitialState());
  late  GetAllRequestsSubscriptionModel getAllRequestsSubscriptionModel  ;
  static ShowRequestSubscriptionCubit get(context) => BlocProvider.of(context);

  void ShowRequestSubscriptionFunction(){
    emit(ShowRequestSubscriptionLoadingState());
    DioHelper.getData(
      url: ShowRequestSubscription,
      token: saveThing.token,

    ).then(
            (value){
          getAllRequestsSubscriptionModel=GetAllRequestsSubscriptionModel.fromJson(value.data);




          emit(ShowRequestSubscriptionSuccessState());

        }
    ).catchError((error){


      print(error.toString());

      emit(ShowRequestSubscriptionErrorState(error));
    }
    );
  }





}