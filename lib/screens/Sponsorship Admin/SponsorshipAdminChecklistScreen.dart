import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/Save_thing.dart';
import 'package:kccd_web/component/card_component.dart';
import 'package:kccd_web/constant/strings.dart';

import '../../bloc/GetCheckList cubit/GetCheckList_cubit.dart';
import '../../bloc/GetCheckList cubit/GetCheckList_state.dart';
import '../../component/components.dart';
import '../../constant/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../loginScreen.dart';
import 'SponsorshipAdminFamilyInformationForChecklistScreen.dart';
import 'SponsorshipAdminFamilyInformationForSOS_Screen.dart';

class SponsorshipAdminChecklistScreen extends StatefulWidget {
  @override
  State<SponsorshipAdminChecklistScreen> createState() => _SponsorshipAdminChecklistScreenState();
}

class _SponsorshipAdminChecklistScreenState extends State<SponsorshipAdminChecklistScreen> {
  final TextEditingController searchController = TextEditingController();
  // 🟡 خريطة الحالات: ما يظهر في الواجهة مقابل ما يُرسل للـ API
  final Map<String, String?> statusOptions = {
    'الكل': null,
    'أبناء الشهداء':  'أبناء الشهداء',
    'أبناء يتامى': 'أبناء يتامى',
    'أبناء لأب مريض':  'أبناء لأب مريض',
    'أبناء لأب فقير': 'أبناء لأب فقير',
    'أبناء لأم مطلقة': 'أبناء لأم مطلقة',
    'مرفوض': 'مرفوض',

  };

  String selectedStatusKey = 'الكل';

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      // _filter();
      GetCheckListCubit.get(context).getCheckList();

    });
  }

  void _filter() {
    // GetCheckListCubit.get(context).getCheckList(
    //   ClassificationSnapshot: statusOptions[selectedStatusKey],
    // );
    if (selectedStatusKey == 'الكل') {
      GetCheckListCubit.get(context).getCheckList();
    } else {
      GetCheckListCubit.get(context).getCheckList(
        ClassificationSnapshot: statusOptions[selectedStatusKey],
      );
    }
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
        children: [

          buildSearchField(
            controller: searchController,
            onChanged: (value) {
            },
          ),


          const SizedBox(height: 10),

          Row(
            children: [
              PopupMenuButton<String>(
                tooltip: "فلترة الحالة",
                onSelected: (String newKey) {
                  setState(() {
                    selectedStatusKey = newKey;
                  });
                  _filter();
                },
                itemBuilder: (BuildContext context) {
                  return statusOptions.keys.map((key) {
                    return PopupMenuItem<String>(
                      value: key,
                      child: Text(key),
                    );
                  }).toList();
                },
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.filter_list, color: ConstColors.orange),
                      const SizedBox(width: 8),
                      Text(
                        selectedStatusKey,
                        style: const TextStyle(color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),


          ListOfFamilies(),
        ],
      ),
    );


  }

  // Widget ListOfFamilies(){
  //   return Expanded(
  //     child: GridView.builder(
  //       gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
  //         // maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
  //         // mainAxisSpacing: 16,
  //         // crossAxisSpacing: 16,
  //         // childAspectRatio: 1, // نسبة العرض إلى الارتفاع
  //           maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
  //           mainAxisSpacing: 10,
  //           crossAxisSpacing: 10,
  //           childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع
  //           mainAxisExtent: 200
  //       ),
  //       itemCount: 12,
  //       itemBuilder: (context, index) {
  //         return Stack(
  //           children: [
  //             buildCardWithOutIcon(
  //
  //               child: Padding(
  //                 padding: const EdgeInsets.only(
  //                     top: 30
  //                 ),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     labeledText(ConstStrings.Provider, "محمد أحمد"),
  //                     SizedBox(height: 10,),
  //
  //                     labeledText(ConstStrings.NumberOfChildren, "3"),
  //                     SizedBox(height: 10,),
  //
  //                     labeledText(ConstStrings.Classification, "أولوية"),
  //                     SizedBox(height: 10,),
  //
  //
  //
  //                   ],
  //                 ),
  //               ),
  //
  //             )
  //
  //                 .animate()
  //                 .fade(delay: (100 * index).ms, duration: 300.ms)
  //                 .scale(begin: Offset(0.95, 0.95)),
  //             Positioned(
  //               bottom: 20,
  //               left: 20,
  //               child: TextButton(
  //                 onPressed: () {
  //                   Navigat_To(context, SponsorshipAdminFamilyInformationForChecklistScreen());
  //                 },
  //                 child: Text(ConstStrings.Details,
  //                   // style: TextStyle(color:ConstColors.orange),
  //                 ),
  //               ),
  //             )
  //           ],
  //         );
  //       },
  //     ),
  //   );
  //
  // }
  Widget ListOfFamilies(){
    return Expanded(
      child: BlocBuilder<GetCheckListCubit, GetCheckListState>(
        builder: (context, state) {
          return ConditionalBuilder(
            condition: state is GetCheckListSuccessState,
            builder: (context) {
              final cubit = GetCheckListCubit.get(context);
              final list = cubit.getCheckListModel!.results;

              if (list.isEmpty) {
                return const Center(child: Text("لا يوجد عائلات"));
              }

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(

                    maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع
                    mainAxisExtent: 200
                ),
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final item = list[index];

                  return Stack(
                    children: [
                      buildCardWithOutIcon(

                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 30
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              labeledText(ConstStrings.Guardian, item.trusteeName),
                              SizedBox(height: 7,),
                              labeledText(ConstStrings.relationshipOfGuardian, item.trusteeRelationshipType),
                              SizedBox(height: 7,),

                              labeledText(ConstStrings.NumberOfChildren,'${item.numberOfChildren }'),
                              SizedBox(height: 7,),
                              labeledText(ConstStrings.Classification, item.classificationSnapshot),
                              SizedBox(height: 7,),




                            ],
                          ),
                        ),

                      )

                          .animate()
                          .fade(delay: (100 * index).ms, duration: 300.ms)
                          .scale(begin: Offset(0.95, 0.95)),
                      Positioned(
                        bottom: 20,
                        left: 20,
                        child: TextButton(
                          onPressed: () {
                            saveThing.FamilyDetectionID=item.familyDetectionID;
                         // Navigat_To(context, SponsorshipAdminFamilyInformationForChecklistScreen());
                            // افتح صفحة التفاصيل
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SponsorshipAdminFamilyInformationForChecklistScreen(
                                  onBack: () {
                                    GetCheckListCubit.get(context)
                                        .getCheckList(ClassificationSnapshot: statusOptions[selectedStatusKey]);
                                  },
                                ),
                              ),
                            );
                          },
                          child: Text(ConstStrings.Details,
                            // style: TextStyle(color:ConstColors.orange),
                          ),
                        ),
                      )
                    ],
                  );
                },
              );
            },
            fallback: (context) {
              if (state is GetCheckListLoadingState) {
                return const Center(
                    child:
                    CircularProgressIndicator(color: ConstColors.darkBlue));
              } else if (state is GetCheckListErrorState) {
                return Center(child: Text("حدث خطأ: ${state.error}"));
              }
              return const SizedBox();
            },
          );
        } ,
      ),
    );

  }




}
