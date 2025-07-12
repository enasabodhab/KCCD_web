
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../Save_thing.dart';


import '../../bloc/GetAllVolunteers cubit/GetAllVolunteers_cubit.dart';
import '../../bloc/GetAllVolunteers cubit/GetAllVolunteers_state.dart';
import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import 'VolunteersAdminProfailVolunteerScreen.dart';


class VolunteerAdminViewAllVolunteerScreen extends StatefulWidget {
  @override
  State<VolunteerAdminViewAllVolunteerScreen> createState() =>
      _VolunteerAdminViewAllVolunteerScreenState();
}

class _VolunteerAdminViewAllVolunteerScreenState
    extends State<VolunteerAdminViewAllVolunteerScreen> {
  final TextEditingController searchController = TextEditingController();

  String selectedStatus = "كل المتطوعين";
  int? selectedProgramId;
// 🟡 خريطة الحالات: ما يظهر في الواجهة مقابل ما يُرسل للـ API
  final Map<String, String?> statusOptions = {
    'كل المتطوعين': null,
    'المتطوعين النشطين': 'نشط',
    'المتطوعين السابقين': 'متطوع سابق',
    'المتطوعين المحذوفين': 'متطوع محذوف',
  };

  String selectedStatusKey = 'كل المتطوعين';

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      _filter();
    });
  }

  void _filter() {
    GetAllVolunteersCubit.get(context).getAllVolunteers(
      status: statusOptions[selectedStatusKey],
      program_id: _showProgramFilters ? selectedProgramId : null,
    );
  }

  bool get _showProgramFilters =>
      statusOptions[selectedStatusKey] == 'نشط' || statusOptions[selectedStatusKey] == null;



  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('المتطوعين'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSearchField(
              controller: searchController,
              onChanged: (value) {},
            ),
            const SizedBox(height: 10),

            /// ✅ فلترة البرامج + زر الحالة
            Row(
              children: [
                PopupMenuButton<String>(
                  tooltip: "فلترة",
                  onSelected: (String newKey) {
                    setState(() {
                      selectedStatusKey = newKey;
                      if (!_showProgramFilters) {
                        selectedProgramId = null;
                      }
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
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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

                const SizedBox(width: 20),

                Expanded(
                  child: _showProgramFilters
                      ? SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        FilterButton(
                          text: 'الكل',
                          isSelected: selectedProgramId == null,
                          onTap: () {
                            setState(() => selectedProgramId = null);
                            _filter();
                          },
                        ),
                        const SizedBox(width: 8),
                        ...[
                          {'id': 1, 'label': 'برنامج المتطوعين'},

                          {'id': 2, 'label': 'برنامج الكفالة'},
                          {'id': 3, 'label': 'برنامج دورات الكبار'},
                          {'id': 4, 'label': 'برنامج دورات الصغار'},
                          {'id': 5, 'label': 'برنامج المكتبة'},
                        ].map((program) => Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4),
                          child: FilterButton(
                            text: '${program['label']}',
                            isSelected:
                            selectedProgramId == program['id'],
                            onTap: () {
                              setState(() => selectedProgramId =
                              program['id'] as int);
                              _filter();
                            },
                          ),
                        )),
                      ],
                    ),
                  )
                      : const SizedBox(), // لا شيء إذا لم تظهر الأزرار
                ),

              ],
            ),

            const SizedBox(height: 10),

            /// ✅ قائمة المتطوعين
            Expanded(
              child: BlocBuilder<GetAllVolunteersCubit, GetAllVolunteersStates>(
                builder: (context, state) {
                  return ConditionalBuilder(
                    condition: state is GetAllVolunteersSuccessState,
                    builder: (context) {
                      final cubit = GetAllVolunteersCubit.get(context);
                      final list = cubit.getAllVolunteersModel.volunteers;

                      if (list.isEmpty) {
                        return const Center(child: Text("لا يوجد متطوعين"));
                      }

                      return GridView.builder(
                        padding: const EdgeInsets.only(top: 20),
                        gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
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
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      labeledText(ConstStrings.volunteerName,
                                          item.fullName),
                                      const SizedBox(height: 10),
                                      labeledText(
                                          ConstStrings.Gender, item.gender),
                                      const SizedBox(height: 10),
                                      // labeledText(
                                      //   ConstStrings.program,
                                      //   item.programs.isNotEmpty
                                      //       ? item.programs
                                      //       .map((p) => p.name)
                                      //       .join('، ')
                                      //       : 'تطوع عام فقط',
                                      // ),
                                      labeledText(
                                        ConstStrings.program,
                                        item.programs.where((p) => p.status == 'نشط').isNotEmpty
                                            ? item.programs
                                            .where((p) => p.status == 'نشط')
                                            .map((p) => p.name)
                                            .join('، ')
                                            : 'تطوع عام فقط',
                                      ),

                                      const SizedBox(height: 10),
                                      labeledText(
                                          'حالة المتطوع', item.status),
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
                                    saveThing.volunteerId = item.volunteerId;
                                    // افتح صفحة التفاصيل
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => VolunteerAdminProfailVolunteerScreen(
                                          onBack: () {
                                            GetAllVolunteersCubit.get(context)
                                                .getAllVolunteers(status: statusOptions[selectedStatusKey], program_id:  _showProgramFilters ? selectedProgramId : null);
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
                      if (state is GetAllVolunteersLoadingState) {
                        return const Center(
                            child: CircularProgressIndicator(
                                color: ConstColors.darkBlue));
                      } else if (state is GetAllVolunteersErrorState) {
                        return Center(
                            child: Text("حدث خطأ: ${state.error}"));
                      }
                      return const SizedBox();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
