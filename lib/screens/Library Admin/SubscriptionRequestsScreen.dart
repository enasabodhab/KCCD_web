import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/ShowRequestSubscription%20cubit/ShowRequestSubscription_cubit.dart';
import '../../Save_thing.dart';
import '../../bloc/ApproveRequestSubscription cubit/ApproveRequestSubscription_cubit.dart';
import '../../bloc/ApproveRequestSubscription cubit/ApproveRequestSubscription_state.dart';
import '../../bloc/ShowRequestSubscription cubit/ShowRequestSubscription_state.dart';
import '../../bloc/deleteRequestSubscription cubit/deleteRequestSubscription_cubit.dart';
import '../../bloc/deleteRequestSubscription cubit/deleteRequestSubscription_state.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class SubscriptionRequestsScreen extends StatefulWidget {
  const SubscriptionRequestsScreen({super.key});

  @override
  State<SubscriptionRequestsScreen> createState() => _SubscriptionRequestsScreenState();
}

class _SubscriptionRequestsScreenState extends State<SubscriptionRequestsScreen> {

  String getStatusText(String status) {
    switch (status) {
      case 'User':
        return 'مستخدم';
      case 'Volunteer':
        return 'متطوع';

      default:
        return 'مستخدم';
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return BlocProvider(
      create: (context) => ShowRequestSubscriptionCubit()..ShowRequestSubscriptionFunction(),
      child: BlocConsumer<ShowRequestSubscriptionCubit, ShowRequestSubscriptionState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              appBar: AppBar(
                title: const Text(
                  "طلبات الاشتراك",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                automaticallyImplyLeading: false,

                backgroundColor: ConstColors.darkBlue,
              ),
              body: Padding(
                padding: const EdgeInsets.all(8),
                child: Stack(
                  children: [
                    Positioned(
                      right: 16,
                      top: 10,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,

                        child: Column(
                          children: [
                            SizedBox(
                              width: 950,
                              child: buildCustomTableHeader([
                                 CustomTableCell(text: 'اسم المشترك', textColor: ConstColors.darkBlue),
                                 CustomTableCell(text: 'نوع المشترك', textColor: ConstColors.darkBlue),
                                 CustomTableCell(text: 'تاريخ إرسال الطلب', textColor: ConstColors.darkBlue),
                                 CustomTableCell(text: 'انتهاء صلاحية الطلب', textColor: ConstColors.darkBlue),
                                 CustomTableCell(isIcon: true), // زر القبول
                                 CustomTableCell(isIcon: true), // زر الحذف
                              ]),
                            ),
                            const SizedBox(height: 7),
                            SizedBox(
                              width: 950,
                              height: screenHeight * 0.74,
                              child: ConditionalBuilder(
                                condition: state is! ShowRequestSubscriptionLoadingState,
                                builder: (context) => ListView.builder(
                                  itemCount: ShowRequestSubscriptionCubit.get(context).getAllRequestsSubscriptionModel.requests.length,
                                  itemBuilder: (context, index) {
                                    if (ShowRequestSubscriptionCubit.get(context).getAllRequestsSubscriptionModel.requests.isEmpty) {
                                      return Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Center(
                                            child: Text(
                                              'لا يوجد طلبات لعرضهم ',
                                              style: TextStyle(
                                                fontFamily: "Cairo",
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey,
                                                fontSize: 50,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    } else {
                                      final request = ShowRequestSubscriptionCubit.get(context).getAllRequestsSubscriptionModel.requests[index];

                                      return buildCustomTableRow(
                                        cells: [
                                          CustomTableCell(text: request.userName ?? ''),
                                          CustomTableCell(text: getStatusText(request.roleName) ?? ''),

                                          CustomTableCell(text: request.requestedAt ?? ''),
                                          CustomTableCell(text: request.expiresAt ?? ''),

                                          BlocProvider(
                                            create: (context) => ApproveRequestSubscriptionCubit(),
                                            child: BlocConsumer<ApproveRequestSubscriptionCubit, ApproveRequestSubscriptionState>(
                                              listener: (context, state) {
                                                if (state is ApproveRequestSubscriptionSuccessState) {
                                                  Navigator.of(context).pop(); // إغلاق النافذة
                                                  ShowRequestSubscriptionCubit.get(context).ShowRequestSubscriptionFunction(); // تحديث المدراء
                                                  showTopLeftSnackbar(context, ApproveRequestSubscriptionCubit.get(context).approveRequestSubscriptionModel!.message);
                                                } else if (state is ApproveRequestSubscriptionErrorState) {
                                                  Navigator.of(context).pop(); // إغلاق النافذة
                                                  showTopLeftSnackbar(context, state.error, isError: true);
                                                }
                                              },
                                              builder: (context, state) {
                                                return CustomTableCell(
                                                  child: Tooltip(
                                                    message: 'قبول الطلب',
                                                    child: IconButton(
                                                      icon: const Icon(Icons.check_circle, color: Colors.green),
                                                      onPressed: () {
                                                        saveThing.requestSubscription_Id = request.requestId;

                                                        showCustomDialog(
                                                          customHeight: 250,
                                                          customWidth: 250,
                                                          context: context,
                                                          title: "تأكيد قبول الطلب",
                                                          contentBuilder: (_) => [
                                                            const Text("هل أنت متأكد أنك تريد قبول  هذا الطلب؟",
                                                                style: TextStyle(fontSize: 16)),
                                                          ],
                                                          primaryButtonText: "تأكيد",
                                                          primaryButtonIcon: Icons.check,
                                                          primaryButtonAction: () {
                                                            ApproveRequestSubscriptionCubit.get(context).approveRequestSubscription();
                                                          },
                                                          secondaryButtonText: "تجاهل",
                                                          secondaryButtonIcon: Icons.cancel,
                                                          secondaryButtonAction: () {
                                                            Navigator.of(context).pop(); // فقط أغلق النافذة
                                                          },
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  isIcon: true,
                                                );
                                              },
                                            ),
                                          ),

                                          BlocProvider(
                                            create: (context) => deleteRequestSubscriptionCubit(),
                                            child: BlocConsumer<deleteRequestSubscriptionCubit, deleteRequestSubscriptionState>(
                                              listener: (context, state) {
                                                if (state is deleteRequestSubscriptionSuccessState) {
                                                  Navigator.of(context).pop(); // إغلاق النافذة
                                                  ShowRequestSubscriptionCubit.get(context).ShowRequestSubscriptionFunction(); // تحديث المدراء
                                                  showTopLeftSnackbar(context, deleteRequestSubscriptionCubit.get(context).delete_Request_SubscriptionModel!.message);
                                                } else if (state is deleteRequestSubscriptionErrorState) {
                                                  Navigator.of(context).pop(); // إغلاق النافذة
                                                  showTopLeftSnackbar(context, state.error, isError: true);
                                                }
                                              },
                                              builder: (context, state) {
                                                return CustomTableCell(
                                                  child: Tooltip(
                                                    message: 'حذف الطلب',
                                                    child: IconButton(
                                                      icon: const Icon(Icons.delete, color: Colors.red),
                                                      onPressed: () {
                                                        saveThing.requestSubscription_Id = request.requestId;

                                                        showCustomDialog(
                                                          customHeight: 250,
                                                          customWidth: 250,
                                                          context: context,
                                                          title: "تأكيد حذف الطلب",
                                                          contentBuilder: (_) => [
                                                            const Text("هل أنت متأكد أنك تريد حذف هذا الطلب؟",
                                                                style: TextStyle(fontSize: 16)),
                                                          ],
                                                          primaryButtonText: "تأكيد",
                                                          primaryButtonIcon: Icons.check,
                                                          primaryButtonAction: () {
                                                            deleteRequestSubscriptionCubit.get(context).deleteRequest();
                                                          },
                                                          secondaryButtonText: "تجاهل",
                                                          secondaryButtonIcon: Icons.cancel,
                                                          secondaryButtonAction: () {
                                                            Navigator.of(context).pop(); // فقط أغلق النافذة
                                                          },
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  isIcon: true,
                                                );
                                              },
                                            ),
                                          ),

                                          // CustomTableCell(
                                          //   isIcon: true,
                                          //   child: Tooltip(
                                          //     message: 'حذف الطلب',
                                          //     child: IconButton(
                                          //       icon: const Icon(Icons.delete, color: Colors.red),
                                          //       onPressed: () => _deleteSubscriber(index),
                                          //     ),
                                          //   ),
                                          // ),
                                        ],
                                      );
                                    }
                                  },
                                ),
                                fallback: (context) => Center(
                                  child: CircularProgressIndicator(color: ConstColors.darkBlue),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );

    // return BlocProvider(
    //   create: (context) => ShowRequestSubscriptionCubit()..ShowRequestSubscriptionFunction(),
    //   child: BlocConsumer<ShowRequestSubscriptionCubit,ShowRequestSubscriptionState>(
    //     listener: (context, state) {
    //
    //     },
    //     builder: (context, state) {
    //       return Directionality(
    //         textDirection: TextDirection.rtl,
    //         child: Scaffold(
    //           appBar: AppBar(
    //             title: const Text(
    //               "طلبات الاشتراك",
    //               style: TextStyle(fontWeight: FontWeight.bold),
    //             ),
    //             backgroundColor: ConstColors.darkBlue,
    //           ),
    //           body: Padding(
    //             padding: const EdgeInsets.all(16),
    //             child: Align(
    //               alignment: Alignment.topRight,
    //               child: LayoutBuilder(
    //                 builder: (context, constraints) {
    //                   double tableWidth = constraints.maxWidth > 1050 ? 1050 : constraints.maxWidth;
    //                   return SingleChildScrollView(
    //                     scrollDirection: Axis.horizontal,
    //                     child: ConstrainedBox(
    //                       constraints: BoxConstraints(minWidth: tableWidth),
    //                       child: Column(
    //                         crossAxisAlignment: CrossAxisAlignment.start,
    //                         children: [
    //                           buildCustomTableHeader([
    //                             const CustomTableCell(text: 'اسم المشترك', textColor: ConstColors.darkBlue),
    //                             const CustomTableCell(text: 'نوع المشترك', textColor: ConstColors.darkBlue),
    //                             const CustomTableCell(text: 'تاريخ إرسال الطلب', textColor: ConstColors.darkBlue),
    //                             const CustomTableCell(text: 'انتهاء صلاحية الطلب', textColor: ConstColors.darkBlue),
    //                             const CustomTableCell(isIcon: true), // زر القبول
    //                             const CustomTableCell(isIcon: true), // زر الحذف
    //                           ]),
    //                           const SizedBox(height: 8),
    //                           SizedBox(
    //                             width: 800,
    //                             height: screenHeight * 0.74,
    //                             child: ConditionalBuilder(
    //                               condition: state is! ShowRequestSubscriptionLoadingState,
    //                               builder: (context) =>  ListView.builder(
    //                                 itemCount:ShowRequestSubscriptionCubit.get(context).getAllRequestsSubscriptionModel.requests.length,
    //                                 itemBuilder: (context, index) {
    //                                   if(ShowRequestSubscriptionCubit.get(context).getAllRequestsSubscriptionModel.requests.isEmpty){
    //                                     return Column(
    //                                       mainAxisAlignment: MainAxisAlignment.center,
    //                                       children: [
    //                                         Center(
    //                                           child: Text(
    //                                             'لا يوجد طلبات لعرضهم ',
    //                                             style:TextStyle(fontFamily: "Cairo",
    //                                                 fontWeight: FontWeight.bold,
    //                                                 color: Colors.grey),
    //
    //
    //                                           ),
    //                                         ),
    //                                       ],
    //                                     );
    //                                   }else
    //                                   {
    //                                     final request = ShowRequestSubscriptionCubit.get(context).getAllRequestsSubscriptionModel.requests[index];
    //
    //                                     return buildCustomTableRow(
    //                                       cells: [
    //                                         CustomTableCell(text: request.userName ?? ''),
    //                                         CustomTableCell(text: request.roleName ?? ''),
    //                                         CustomTableCell(text: request.requestedAt ?? ''),
    //                                         CustomTableCell(text: request.expiresAt ?? ''),
    //                                         CustomTableCell(
    //                                           isIcon: true,
    //                                           child: Tooltip(
    //                                             message: 'قبول الطلب',
    //                                             child: IconButton(
    //                                               icon: const Icon(Icons.check_circle, color: Colors.green),
    //                                               onPressed: () => _acceptSubscriber(index),
    //                                             ),
    //                                           ),
    //                                         ),
    //                                         CustomTableCell(
    //                                           isIcon: true,
    //                                           child: Tooltip(
    //                                             message: 'حذف الطلب',
    //                                             child: IconButton(
    //                                               icon: const Icon(Icons.delete, color: Colors.red),
    //                                               onPressed: () => _deleteSubscriber(index),
    //                                             ),
    //                                           ),
    //                                         ),
    //                                       ],
    //                                     );
    //                                   }
    //                                 },
    //                               ),
    //                               fallback:(contex)=>Center(child: CircularProgressIndicator(color: ConstColors.darkBlue ,)) ,
    //
    //                             ),
    //                           ),
    //                         ],
    //                       ),
    //                     ),
    //                   );
    //                 },
    //               ),
    //             ),
    //           ),
    //         ),
    //       );
    //     },
    //   ),
    // );
  }
}
