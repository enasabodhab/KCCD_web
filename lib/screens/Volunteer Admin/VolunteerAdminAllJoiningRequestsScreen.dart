
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../Save_thing.dart';


import '../../bloc/GetAllJoiningRequests cubit/GetAllJoiningRequests_cubit.dart';
import '../../bloc/GetAllJoiningRequests cubit/GetAllJoiningRequests_state.dart';
import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import 'VolunteerAdminVolunteerProfileForJoiningRequestsScreen.dart';

class VolunteerAdminAllJoiningRequestsScreen extends StatefulWidget {
  @override
  State<VolunteerAdminAllJoiningRequestsScreen> createState() =>
      _VolunteerAdminAllJoiningRequestsScreenState();
}

class _VolunteerAdminAllJoiningRequestsScreenState
    extends State<VolunteerAdminAllJoiningRequestsScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    Future.delayed(Duration.zero, () {
      GetAllJoiningRequestsCubit.get(context)
          .getAllJoiningRequests(status: 'pending');
    });


    _tabController!.addListener(() {
      if (_tabController!.indexIsChanging) return;

      String status;
      switch (_tabController!.index) {
        case 0:
          status = 'pending';
          break;
        case 1:
          status = 'rejected';
          break;
        case 2:
          status = 'accepted';
          break;
        default:
          status = 'pending';
      }

      GetAllJoiningRequestsCubit.get(context)
          .getAllJoiningRequests(status: status);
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

    return Scaffold(
      appBar: AppBar(
        title: Text('طلبات الانتساب '),
        automaticallyImplyLeading: false,

      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSearchField(
              controller: searchController,
              onChanged: (value) {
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
                  Tab(text: ConstStrings.AcceptedRequests),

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
                  buildVolunteerRequestsTab(status: 'accepted'), // ✅ الجديد

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget buildVolunteerRequestsTab({required String status}) {
    int? selectedProgramId;

    return StatefulBuilder(
      builder: (context, setState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 10,
            ),
            // ✅ سطر الفلاتر
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterButton(
                    text: 'الكل',
                    isSelected: selectedProgramId == null,
                    onTap: () {
                      setState(() => selectedProgramId = null);
                      GetAllJoiningRequestsCubit.get(context)
                          .getAllJoiningRequests(status: status);
                    },
                  ),
                  const SizedBox(width: 8),
                  FilterButton(
                    text: 'برنامج الكفالة',
                    isSelected: selectedProgramId == 2,
                    onTap: () {
                      setState(() => selectedProgramId = 2);
                      GetAllJoiningRequestsCubit.get(context)
                          .getAllJoiningRequests(status: status, program: 2);
                    },
                  ),
                  const SizedBox(width: 8),
                  FilterButton(
                    text: 'برنامج دورات الكبار',
                    isSelected: selectedProgramId == 3,
                    onTap: () {
                      setState(() => selectedProgramId = 3);
                      GetAllJoiningRequestsCubit.get(context)
                          .getAllJoiningRequests(status: status, program: 3);
                    },
                  ),
                  const SizedBox(width: 8),
                  FilterButton(
                    text: 'برنامج دورات الصغار',
                    isSelected: selectedProgramId == 4,
                    onTap: () {
                      setState(() => selectedProgramId = 4);
                      GetAllJoiningRequestsCubit.get(context)
                          .getAllJoiningRequests(status: status, program: 4);
                    },
                  ),
                  const SizedBox(width: 8),
                  FilterButton(
                    text: 'برنامج المكتبة',
                    isSelected: selectedProgramId ==5,
                    onTap: () {
                      setState(() => selectedProgramId = 5);
                      GetAllJoiningRequestsCubit.get(context)
                          .getAllJoiningRequests(status: status, program: 5);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // ✅ قائمة الطلبات بعد الفلترة
            Expanded(
              child: BlocBuilder<GetAllJoiningRequestsCubit, GetAllJoiningRequestsStates>(
                builder: (context, state) {
                  return ConditionalBuilder(
                    condition: state is GetAllJoiningRequestsSuccessState,
                    builder: (context) {
                      final cubit = GetAllJoiningRequestsCubit.get(context);
                      final list = cubit.getAllJoiningRequestsModel.requests;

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
                                      labeledText(ConstStrings.volunteerName, item.volunteer.firstName+" "+item.volunteer.fatherName+" "+item.volunteer.lastName),
                                      const SizedBox(height: 10),
                                      labeledText(ConstStrings.Gender, item.volunteer.gender),
                                      const SizedBox(height: 10),
                                      labeledText(
                                        ConstStrings.program,
                                        item.programs.isNotEmpty
                                            ? item.programs.map((p) => p.program.programName).join('، ')
                                            : 'تطوع عام فقط',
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
                                    saveThing.volunteerRequest_Id = item.requestId;
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => VolunteerAdminVolunteerProfileForRequestsScreen(
                                          onBack: () {
                                            GetAllJoiningRequestsCubit.get(context)
                                                .getAllJoiningRequests(status: status, program:  selectedProgramId);
                                          },
                                        ),
                                      ),
                                    );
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
                      if (state is GetAllJoiningRequestsLoadingState) {
                        return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue));
                      } else if (state is GetAllJoiningRequestsErrorState) {
                        return Center(child: Text("حدث خطأ: ${state.error}"));
                      }
                      return const SizedBox();
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

}

