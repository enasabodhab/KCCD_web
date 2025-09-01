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
import '../Volunteer Admin/VolunteersAdminProfailVolunteerScreen.dart';
import 'SponsorshipAdminProfailVolunteerScreen.dart';

class SponsorshipAdminViewVolunteerScreen extends StatefulWidget {
  @override
  State<SponsorshipAdminViewVolunteerScreen> createState() =>
      _SponsorshipAdminViewVolunteerScreenState();
}

class _SponsorshipAdminViewVolunteerScreenState
    extends State<SponsorshipAdminViewVolunteerScreen> {
  final TextEditingController searchController = TextEditingController();

  // String selectedStatusKey = 'كل المتطوعين';
  //
  // // خريطة الحالات: ما يظهر في الواجهة مقابل ما يُرسل للـ API
  // final Map<String, String?> statusOptions = {
  //   'كل المتطوعين': null,
  //   'المتطوعين النشطين': 'نشط',
  //   'المتطوعين السابقين': 'متطوع سابق',
  //   'المتطوعين المحذوفين': 'متطوع محذوف',
  // };
  //
  // // نظرًا لأننا نريد فقط برنامج الكفالة (id = 2)، نخزن هذا الرقم ثابتًا
  // final int selectedProgramId = 2;

  // @override
  // void initState() {
  //   super.initState();
  //   Future.delayed(Duration.zero, () {
  //     _filter();
  //   });
  // }
  //
  // void _filter() {
  //   GetAllVolunteersCubit.get(context).getAllVolunteers(
  //     status: statusOptions[selectedStatusKey],
  //     program_id: selectedProgramId,  // هنا نمرر فقط برنامج الكفالة (2)
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>GetAllVolunteersCubit()..getAllVolunteers(
        status: 'نشط',
        program_id: 2
      ) ,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('المتطوعين - برنامج الكفالة'),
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
                  // يمكن إضافة خاصية البحث هنا إذا كان مدعومًا من الكيوبت
                },
              ),
              const SizedBox(height: 10),

              /// فلترة الحالة فقط (بدون فلترة البرامج، لأننا مخصصين لبرنامج الكفالة)


              /// قائمة المتطوعين
              Expanded(
                child: BlocBuilder<GetAllVolunteersCubit, GetAllVolunteersState>(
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
                                        labeledText(
                                            ConstStrings.volunteerName, item.fullName),
                                        const SizedBox(height: 10),
                                        labeledText(ConstStrings.Gender, item.gender),
                                        const SizedBox(height: 10),
                                        labeledText(
                                          ConstStrings.program,
                                          item.programs
                                              .where((p) => p.status == 'نشط')
                                              .isNotEmpty
                                              ? item.programs
                                              .where((p) => p.status == 'نشط')
                                              .map((p) => p.name)
                                              .join('، ')
                                              : 'تطوع عام فقط',
                                        ),
                                        const SizedBox(height: 10),
                                        labeledText('حالة المتطوع', item.status),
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
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              SponsorshipAdminProfailVolunteerScreen(
                                                onBack: () {
                                                  GetAllVolunteersCubit.get(context)
                                                      .getAllVolunteers(
                                                      status: 'نشط',
                                                      program_id: 2);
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
                              child:
                              CircularProgressIndicator(color: ConstColors.darkBlue));
                        } else if (state is GetAllVolunteersErrorState) {
                          return Center(child: Text("حدث خطأ: ${state.error}"));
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
      ),
    );
  }
}
