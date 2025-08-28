import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/showSubscribeUsersInLibrary%20cubit/showSubscribeUsersInLibrary_cubit.dart';
import '../../Save_thing.dart';
import '../../bloc/cancelSubscribeForUser cubit/cancelSubscribeForUser_cubit.dart';
import '../../bloc/cancelSubscribeForUser cubit/cancelSubscribeForUser_state.dart';
import '../../bloc/renewSubscribeForUser cubit/renewSubscribeForUser_cubit.dart';
import '../../bloc/renewSubscribeForUser cubit/renewSubscribeForUser_state.dart';
import '../../bloc/showSubscribeUsersInLibrary cubit/showSubscribeUsersInLibrary_state.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import 'borrowedBooksForSubscriber.dart';

class SubscribersScreen extends StatefulWidget {
  const SubscribersScreen({super.key});

  @override
  State<SubscribersScreen> createState() => _SubscribersScreenState();
}

class _SubscribersScreenState extends State<SubscribersScreen> {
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
      create: (context) => showSubscribeUsersInLibraryCubit()..ShowSubscribeUsersInLibrary(),
      child: BlocConsumer<showSubscribeUsersInLibraryCubit,showSubscribeUsersInLibraryState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,

                title: const Text(
                  "قائمة المشتركين",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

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
                              width: 1010,
                              child: buildCustomTableHeader([
                              const CustomTableCell(text: 'اسم المشترك', textColor: ConstColors.darkBlue),
                            const CustomTableCell(text: 'نوع المشترك', textColor: ConstColors.darkBlue),
                            const CustomTableCell(text: 'تاريخ البداية', textColor: ConstColors.darkBlue),
                            const CustomTableCell(text: 'تاريخ النهاية', textColor: ConstColors.darkBlue),
                            const CustomTableCell(isIcon: true),
                            const CustomTableCell(isIcon: true),
                                const CustomTableCell(isIcon: true),

                              ]),
                            ),
                            const SizedBox(height: 7),
                            SizedBox(
                              width: 1010,
                              height: screenHeight * 0.74,
                              child:
                              ConditionalBuilder(
                                condition: state is! showSubscribeUsersInLibraryLoadingState,
                                builder: (context) => ListView.builder(

                                  itemCount: showSubscribeUsersInLibraryCubit.get(context).ShowSubscribeUsersInLibraryModel.subscriptions.length,
                                  itemBuilder: (context, index) {
                                    if (showSubscribeUsersInLibraryCubit.get(context).ShowSubscribeUsersInLibraryModel.subscriptions.isEmpty) {
                                      return Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Center(
                                            child: Text(
                                              'لا يوجد مشتركين لعرضهم ',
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
                                      final subscriper = showSubscribeUsersInLibraryCubit.get(context).ShowSubscribeUsersInLibraryModel.subscriptions[index];

                                      return buildCustomTableRow(

                                        cells: [
                                          CustomTableCell(text: subscriper.userName ?? ''),
                                          // CustomTableCell(text: subscriper.roleName ?? ''),
                                          CustomTableCell(text: getStatusText(subscriper.roleName) ?? ''),

                                          CustomTableCell(text: subscriper.subscriptionDate ?? ''),
                                          CustomTableCell(text: subscriper.subscriptionEnd ?? ''),
                                          CustomTableCell(
                                            child: Tooltip(
                                              message: ' الكتب المستعارة للمشترك',
                                              child: IconButton(
                                                icon: const Icon(Icons.menu_book_outlined, color: Colors.blue),
                                                onPressed: () {
                                                  saveThing.user_Id =subscriper.user_id ;
                                                  Navigat_To(context, borrowedBooksForSubscriber());


                                                },
                                              ),
                                            ),
                                            isIcon: true,
                                          ),
                                          BlocProvider(
                                            create: (context) => renewSubscribeForUserCubit(),
                                            child: BlocConsumer<renewSubscribeForUserCubit, renewSubscribeForUserState>(
                                              listener: (context, state) {
                                                if (state is renewSubscribeForUserSuccessState) {
                                                  Navigator.of(context).pop(); // إغلاق النافذة
                                                  showSubscribeUsersInLibraryCubit.get(context).ShowSubscribeUsersInLibrary();
                                                  showTopLeftSnackbar(context, renewSubscribeForUserCubit.get(context).RenewSubscribeForUserModel!.message);
                                                } else if (state is renewSubscribeForUserErrorState) {
                                                  Navigator.of(context).pop(); // إغلاق النافذة
                                                  showTopLeftSnackbar(context, state.error, isError: true);
                                                }
                                              },
                                              builder: (context, state) {
                                                return CustomTableCell(
                                                  child: Tooltip(
                                                    message: 'تجديد الاشتراك',
                                                    child: IconButton(
                                                      icon: const Icon(Icons.refresh, color: Colors.orange),
                                                      onPressed: () {
                                                        saveThing.user_Id =subscriper.user_id ;

                                                        showCustomDialog(
                                                          customHeight: 250,
                                                          customWidth: 250,
                                                          context: context,
                                                          title: "تأكيد تجديد الاشتراك",
                                                          contentBuilder: (_) => [
                                                            const Text("هل أنت متأكد أنك تريد تجديد الاشتراك؟",
                                                                style: TextStyle(fontSize: 16)),
                                                          ],
                                                          primaryButtonText: "تأكيد",
                                                          primaryButtonIcon: Icons.check,
                                                          primaryButtonAction: () {
                                                            renewSubscribeForUserCubit.get(context).RenewSubscribeForUser();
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
                                            create: (context) => cancelSubscribeForUserCubit(),
                                            child: BlocConsumer<cancelSubscribeForUserCubit, cancelSubscribeForUserState>(
                                              listener: (context, state) {
                                                if (state is cancelSubscribeForUserSuccessState) {
                                                  Navigator.of(context).pop(); // إغلاق النافذة
                                                  showSubscribeUsersInLibraryCubit.get(context).ShowSubscribeUsersInLibrary();
                                                  showTopLeftSnackbar(context, cancelSubscribeForUserCubit.get(context).CancelSubscribeForUserModel!.message);
                                                } else if (state is cancelSubscribeForUserErrorState) {
                                                  Navigator.of(context).pop(); // إغلاق النافذة
                                                  showTopLeftSnackbar(context, state.error, isError: true);
                                                }
                                              },
                                              builder: (context, state) {
                                                return CustomTableCell(
                                                  child: Tooltip(
                                                    message: 'حذف المشترك',
                                                    child: IconButton(
                                                      icon: const Icon(Icons.delete, color: Colors.red),
                                                      onPressed: () {
                                                        saveThing.user_Id = subscriper.user_id ;

                                                        showCustomDialog(
                                                          customHeight: 250,
                                                          customWidth: 250,
                                                          context: context,
                                                          title: "تأكيد حذف المشترك",
                                                          contentBuilder: (_) => [
                                                            const Text("هل أنت متأكد أنك تريد حذف هذا المشترك؟",
                                                                style: TextStyle(fontSize: 16)),
                                                          ],
                                                          primaryButtonText: "تأكيد",
                                                          primaryButtonIcon: Icons.check,
                                                          primaryButtonAction: () {
                                                            cancelSubscribeForUserCubit.get(context).CancelSubscribeForUser();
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

  }
}
