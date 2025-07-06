// // import 'package:flutter/material.dart';
// // import 'package:kccd_web/component/button_component.dart';
// // import 'package:kccd_web/component/card_component.dart';
// // import 'package:kccd_web/constant/strings.dart';
// //
// // import '../../component/components.dart';
// // import '../../constant/colors.dart';
// // import 'package:flutter_animate/flutter_animate.dart';
// // import 'package:responsive_framework/responsive_framework.dart';
// //
// // import 'VolunteerProfileScreen.dart';
// //
// //
// //
// //
// // class VolunteerAdminRequestsScreen extends StatefulWidget {
// //   @override
// //   State<VolunteerAdminRequestsScreen> createState() => _VolunteerAdminRequestsScreenState();
// // }
// //
// // class _VolunteerAdminRequestsScreenState extends State<VolunteerAdminRequestsScreen>
// //      with SingleTickerProviderStateMixin{
// //   TabController? _tabController;
// //   @override
// //   void initState() {
// //     super.initState();
// //     _tabController = TabController(length: 2, vsync: this,
// //     );
// //   }
// //
// //   @override
// //   void dispose() {
// //     _tabController?.dispose();
// //     super.dispose();
// //   }
// //   final TextEditingController searchController = TextEditingController();
// //
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final screenWidth = MediaQuery.of(context).size.width;
// //     final screenHeight = MediaQuery.of(context).size.height;
// //
// //     int crossAxisCount = 2;
// //
// //     if (screenWidth >= 1200) {
// //       crossAxisCount = 4;
// //     } else if (screenWidth >= 800) {
// //       crossAxisCount = 3;
// //     }
// //
// //     return Padding(
// //       padding: const EdgeInsets.all(16.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //
// //           buildSearchField(
// //             controller: searchController,
// //             onChanged: (value) {
// //             },
// //           ),
// //
// //
// //           SizedBox(height: 10),
// //
// //           SizedBox(
// //             width: screenWidth * 0.4,
// //             child: TabBar(
// //
// //               controller: _tabController,
// //               tabs: [
// //                 Tab(text: ConstStrings.PendingRequests),
// //                 Tab(text: ConstStrings.RejectedRequests),
// //
// //
// //               ],
// //               labelColor: ConstColors.darkBlue,
// //               indicatorColor: ConstColors.darkBlue,
// //
// //               dividerColor: Colors.white,
// //             ),
// //           ),
// //
// //           Expanded(
// //             child: TabBarView(
// //
// //               controller: _tabController,
// //               children: [
// //                 PendingRequests(),
// //                 RejectedRequests(),
// //               ],
// //             ),
// //           ),
// //
// //
// //
// //         ],
// //       ),
// //     );
// //
// //
// //   }
// //
// //   Widget PendingRequests(){
// //     return Column(
// //       children: [
// //
// //
// //
// //         SizedBox(height: 20),
// //
// //         Expanded(
// //           child: GridView.builder(
// //             gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
// //                 maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
// //                 mainAxisSpacing: 10,
// //                 crossAxisSpacing: 10,
// //                 childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع
// //                 mainAxisExtent: 200
// //             ),
// //             itemCount: 12,
// //             itemBuilder: (context, index) {
// //               return Stack(
// //                 children: [
// //                   buildCardWithOutIcon(
// //
// //                     child: Padding(
// //                       padding: const EdgeInsets.only(
// //                           top: 40
// //                       ),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           labeledText(ConstStrings.volunteerName, "محمد أحمد"),
// //                           SizedBox(height: 10,),
// //
// //                           labeledText(ConstStrings.Gender, "3"),
// //                           SizedBox(height: 10,),
// //
// //                           labeledText(ConstStrings.program, "أولوية"),
// //                           SizedBox(height: 10,),
// //
// //
// //
// //                         ],
// //                       ),
// //                     ),
// //
// //                   )
// //
// //                       .animate()
// //                       .fade(delay: (100 * index).ms, duration: 300.ms)
// //                       .scale(begin: Offset(0.95, 0.95)),
// //                   Positioned(
// //                     bottom: 25,
// //                     left: 20,
// //                     child: TextButton(
// //                       onPressed: () {
// //                         Navigat_To(context, VolunteerProfileScreen());
// //
// //                       },
// //                       child: Text(ConstStrings.Details,
// //                       ),
// //                     ),
// //                   )
// //                 ],
// //               );
// //             },
// //           ),
// //         ),
// //
// //       ],
// //     )
// //     ;
// //   }
// //   Widget RejectedRequests(){
// //     return Column(
// //       children: [
// //
// //
// //         SizedBox(height: 20),
// //
// //         Expanded(
// //           child: GridView.builder(
// //             gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
// //
// //                 maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
// //                 mainAxisSpacing: 10,
// //                 crossAxisSpacing: 10,
// //                 childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع
// //                 mainAxisExtent: 200
// //             ),
// //             itemCount: 12,
// //             itemBuilder: (context, index) {
// //               return Stack(
// //                 children: [
// //                   buildCardWithOutIcon(
// //
// //                     child: Padding(
// //                       padding: const EdgeInsets.only(
// //                           top: 40
// //                       ),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           labeledText(ConstStrings.Provider, "محمد أحمد"),
// //                           SizedBox(height: 5,),
// //
// //                           labeledText(ConstStrings.NumberOfChildren, "3"),
// //                           SizedBox(height: 5,),
// //
// //                           labeledText(ConstStrings.Classification, "أولوية"),
// //                           // SizedBox(height: 5,),
// //
// //                           // labeledText(ConstStrings.TotalBalance, "500 ل.س"),
// //                           SizedBox(height: 30,),
// //
// //
// //
// //                         ],
// //                       ),
// //                     ),
// //
// //                   )
// //
// //                       .animate()
// //                       .fade(delay: (100 * index).ms, duration: 300.ms)
// //                       .scale(begin: Offset(0.95, 0.95)),
// //
// //                   Positioned(
// //                     bottom: 25,
// //                     left: 20,
// //                     child: TextButton(
// //                       onPressed: () {
// //
// //                       },
// //                       child: Text(ConstStrings.Details,
// //                         // style: TextStyle(color:ConstColors.orange),
// //                       ),
// //                     ),
// //                   )
// //                 ],
// //               );
// //             },
// //           ),
// //         ),
// //
// //       ],
// //     )
// //     ;
// //   }
// //
// //
// //
// //
// // }
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_animate/flutter_animate.dart';
//
// import '../../bloc/GetAllVolunteerRequests cubit/GetAllVolunteerRequests_cubit.dart';
// import '../../bloc/GetAllVolunteerRequests cubit/GetAllVolunteerRequests_state.dart';
//
// import '../../component/card_component.dart';
// import '../../component/components.dart';
// import '../../constant/colors.dart';
// import '../../constant/strings.dart';
// import '../../models/GetAllVolunteerRequests_model.dart';
//
// import 'VolunteerProfileScreen.dart';
//
// class VolunteerAdminRequestsScreen extends StatefulWidget {
//   @override
//   State<VolunteerAdminRequestsScreen> createState() => _VolunteerAdminRequestsScreenState();
// }
//
// class _VolunteerAdminRequestsScreenState extends State<VolunteerAdminRequestsScreen>
//     with SingleTickerProviderStateMixin {
//   TabController? _tabController;
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//
//     Future.delayed(Duration.zero, () {
//       GetAllVolunteerRequestsCubit.get(context).getAllVolunteerRequests(status: 'pending');
//     });
//
//     _tabController!.addListener(() {
//       if (_tabController!.indexIsChanging) return;
//       final status = _tabController!.index == 0 ? 'pending' : 'rejected';
//       GetAllVolunteerRequestsCubit.get(context).getAllVolunteerRequests(status: status);
//     });
//   }
//
//   @override
//   void dispose() {
//     _tabController?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return BlocProvider(
//       create: (_) => GetAllVolunteerRequestsCubit(),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(
//               width: screenWidth * 0.4,
//               child: TabBar(
//                 controller: _tabController,
//                 tabs: const [
//                   Tab(text: ConstStrings.PendingRequests),
//                   Tab(text: ConstStrings.RejectedRequests),
//                 ],
//                 labelColor: ConstColors.darkBlue,
//                 indicatorColor: ConstColors.darkBlue,
//                 dividerColor: Colors.white,
//               ),
//             ),
//             Expanded(
//               child: TabBarView(
//                 controller: _tabController,
//                 children: [
//                   buildVolunteerRequestsTab(status: 'pending'),
//                   buildVolunteerRequestsTab(status: 'rejected'),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildVolunteerRequestsTab({required String status}) {
//     return BlocBuilder<GetAllVolunteerRequestsCubit, GetAllVolunteerRequestsStates>(
//       builder: (context, state) {
//         if (state is GetAllVolunteerRequestsLoadingState) {
//           return Center(child: CircularProgressIndicator());
//         } else if (state is GetAllVolunteerRequestsErrorState) {
//           return Center(child: Text("حدث خطأ: ${state.error}"));
//         } else if (state is GetAllVolunteerRequestsSuccessState) {
//           final cubit = GetAllVolunteerRequestsCubit.get(context);
//           final list = cubit.getAllVolunteerRequestsModel.requests;
//
//           if (list.isEmpty) {
//             return Center(child: Text("لا توجد طلبات"));
//           }
//
//           return GridView.builder(
//             padding: const EdgeInsets.only(top: 20),
//             gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
//               maxCrossAxisExtent: 300,
//               mainAxisSpacing: 10,
//               crossAxisSpacing: 10,
//               childAspectRatio: 1.2,
//               mainAxisExtent: 200,
//             ),
//             itemCount: list.length,
//             itemBuilder: (context, index) {
//               final item = list[index];
//
//               return Stack(
//                 children: [
//                   buildCardWithOutIcon(
//                     child: Padding(
//                       padding: const EdgeInsets.only(top: 40),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           labeledText(ConstStrings.volunteerName, item.fullName),
//                           const SizedBox(height: 10),
//                           labeledText(ConstStrings.Gender, item.gender),
//                           const SizedBox(height: 10),
//                           // labeledText(ConstStrings.program, item.programs.isNotEmpty ? item.programs[0].name : 'لا يوجد'),
//                           labeledText(
//                             ConstStrings.program,
//                             item.programs.isNotEmpty
//                                 ? item.programs.map((p) => p.name).join('، ')
//                                 : 'لا يوجد',
//                           ),
//
//                         ],
//                       ),
//                     ),
//                   ).animate().fade(delay: (100 * index).ms).scale(begin: const Offset(0.95, 0.95)),
//                   Positioned(
//                     bottom: 25,
//                     left: 20,
//                     child: TextButton(
//                       onPressed: () {
//                         Navigat_To(context, VolunteerProfileScreen());
//                       },
//                       child: const Text(ConstStrings.Details),
//                     ),
//                   ),
//                 ],
//               );
//             },
//           );
//         }
//
//         return const SizedBox(); // الحالة الأولية
//       },
//     );
//   }
// }
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../Save_thing.dart';
import '../../bloc/GetAllVolunteerRequests cubit/GetAllVolunteerRequests_cubit.dart';
import '../../bloc/GetAllVolunteerRequests cubit/GetAllVolunteerRequests_state.dart';

import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import '../../models/GetAllVolunteerRequests_model.dart';
import 'VolunteerProfileScreen.dart';

class VolunteerAdminRequestsScreen extends StatefulWidget {
  @override
  State<VolunteerAdminRequestsScreen> createState() =>
      _VolunteerAdminRequestsScreenState();
}

class _VolunteerAdminRequestsScreenState
    extends State<VolunteerAdminRequestsScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    Future.delayed(Duration.zero, () {
      GetAllVolunteerRequestsCubit.get(context)
          .getAllVolunteerRequests(status: 'pending');
    });

    _tabController!.addListener(() {
      if (_tabController!.indexIsChanging) return;
      final status = _tabController!.index == 0 ? 'pending' : 'rejected';
      GetAllVolunteerRequestsCubit.get(context)
          .getAllVolunteerRequests(status: status);
    });
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = 2;

    if (screenWidth >= 1200) {
      crossAxisCount = 4;
    } else if (screenWidth >= 800) {
      crossAxisCount = 3;
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildSearchField(
            controller: searchController,
            onChanged: (value) {
              // يمكنك ربط البحث هنا لاحقاً
            },
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: screenWidth * 0.4,
            child: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: ConstStrings.PendingRequests),
                Tab(text: ConstStrings.RejectedRequests),
              ],
              labelColor: ConstColors.darkBlue,
              indicatorColor: ConstColors.darkBlue,
              dividerColor: Colors.white,
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                buildVolunteerRequestsTab(status: 'pending'),
                buildVolunteerRequestsTab(status: 'rejected'),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget buildVolunteerRequestsTab({required String status}) {
    return BlocBuilder<GetAllVolunteerRequestsCubit, GetAllVolunteerRequestsStates>(
      builder: (context, state) {
        return ConditionalBuilder(
          condition: state is GetAllVolunteerRequestsSuccessState,
          builder: (context) {
            final cubit = GetAllVolunteerRequestsCubit.get(context);
            final list = cubit.getAllVolunteerRequestsModel.requests;

            if (list.isEmpty) {
              return const Center(child: Text("لا توجد طلبات"));
            }

            return GridView.builder(
              padding: const EdgeInsets.only(top: 20),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 300,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1,
                mainAxisExtent: 250,
              ),
              itemCount: list.length,
              itemBuilder: (context, index) {
                final item = list[index];

                return Stack(
                  children: [
                    buildCardWithOutIcon(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            labeledText(ConstStrings.volunteerName, item.fullName),
                            const SizedBox(height: 10),
                            labeledText(ConstStrings.Gender, item.gender),
                            const SizedBox(height: 10),
                            labeledText(
                              ConstStrings.program,
                              item.programs.isNotEmpty
                                  ? item.programs.map((p) => p.name).join('، ')
                                  : 'تطوع عام ',
                            ),
                          ],
                        ),
                      ),
                    )
                        .animate()
                        .fade(delay: (100 * index).ms)
                        .scale(begin: const Offset(0.95, 0.95)),
                    Positioned(
                      bottom: 25,
                      left: 20,
                      child: TextButton(
                        onPressed: () {
                          saveThing.volunteerRequest_Id=item.requestId;
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => VolunteerProfileScreen(
                                onBack: () {
                                  list[index].status =='pending'
                                 ? GetAllVolunteerRequestsCubit.get(context).getAllVolunteerRequests(status: 'pending')
                                      :GetAllVolunteerRequestsCubit.get(context).getAllVolunteerRequests(status: 'rejected');
                                },
                              ),
                            ),
                          );

                          // Navigat_To(context, VolunteerProfileScreen());
                        },
                        child: const Text(ConstStrings.Details),
                      ),
                    ),
                  ],
                );
              },
            );
          },
          fallback: (context) {
            if (state is GetAllVolunteerRequestsLoadingState) {
              return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue ,));
            } else if (state is GetAllVolunteerRequestsErrorState) {
              return Center(child: Text("حدث خطأ: ${state.error}"));
            }
            return const SizedBox(); // للحالة الأولية
          },
        );
      },
    );
  }

  // Widget buildVolunteerRequestsTab({required String status}) {
  //   return BlocBuilder<GetAllVolunteerRequestsCubit, GetAllVolunteerRequestsStates>(
  //     builder: (context, state) {
  //       if (state is GetAllVolunteerRequestsLoadingState) {
  //         return const Center(child: CircularProgressIndicator());
  //       } else if (state is GetAllVolunteerRequestsErrorState) {
  //         return Center(child: Text("حدث خطأ: ${state.error}"));
  //       } else if (state is GetAllVolunteerRequestsSuccessState) {
  //         final cubit = GetAllVolunteerRequestsCubit.get(context);
  //         final list = cubit.getAllVolunteerRequestsModel.requests;
  //
  //         if (list.isEmpty) {
  //           return const Center(child: Text("لا توجد طلبات"));
  //         }
  //
  //         return GridView.builder(
  //           padding: const EdgeInsets.only(top: 20),
  //           gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
  //             maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
  //             mainAxisSpacing: 16,
  //             crossAxisSpacing: 16,
  //             childAspectRatio: 1, // نسبة العرض إلى الارتفاع
  //             mainAxisExtent: 250,
  //           ),
  //           itemCount: list.length,
  //           itemBuilder: (context, index) {
  //             final item = list[index];
  //
  //             return Stack(
  //               children: [
  //                 buildCardWithOutIcon(
  //                   child: Padding(
  //                     padding: const EdgeInsets.only(top: 40),
  //                     child: Column(
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         labeledText(ConstStrings.volunteerName, item.fullName),
  //                         const SizedBox(height: 10),
  //                         labeledText(ConstStrings.Gender, item.gender),
  //                         const SizedBox(height: 10),
  //                         labeledText(
  //                           ConstStrings.program,
  //                           item.programs.isNotEmpty
  //                               ? item.programs.map((p) => p.name).join('، ')
  //                               : 'لا يوجد',
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 )
  //                     .animate()
  //                     .fade(delay: (100 * index).ms)
  //                     .scale(begin: const Offset(0.95, 0.95)),
  //                 Positioned(
  //                   bottom: 25,
  //                   left: 20,
  //                   child: TextButton(
  //                     onPressed: () {
  //                       Navigat_To(context, VolunteerProfileScreen());
  //                     },
  //                     child: const Text(ConstStrings.Details),
  //                   ),
  //                 ),
  //               ],
  //             );
  //           },
  //         );
  //       }
  //
  //       return const SizedBox(); // الحالة الأولية
  //     },
  //   );
  // }
}
