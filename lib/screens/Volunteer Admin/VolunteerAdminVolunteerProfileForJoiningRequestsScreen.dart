
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../bloc/AcceptJoiningRequest cubit/AcceptJoiningRequest_cubit.dart';
import '../../bloc/AcceptJoiningRequest cubit/AcceptJoiningRequest_state.dart';
import '../../bloc/GetJoiningRequestByID cubit/GetJoiningRequestByID_cubit.dart';
import '../../bloc/GetJoiningRequestByID cubit/GetJoiningRequestByID_state.dart';
import '../../bloc/RejectJoiningRequest cubit/RejectJoiningRequest_cubit.dart';
import '../../bloc/RejectJoiningRequest cubit/RejectJoiningRequest_state.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../constant/colors.dart';
import '../../component/button_component.dart';
import '../../constant/strings.dart';

class VolunteerAdminVolunteerProfileForRequestsScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const VolunteerAdminVolunteerProfileForRequestsScreen({super.key, this.onBack});


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetJoiningRequestByIDCubit()..getJoiningRequestByID(),
      child:  BlocConsumer<GetJoiningRequestByIDCubit,GetJoiningRequestByIDStates>(
          listener: (context, state) {

          },
          builder: (context, state) {
            if (state is GetJoiningRequestByIDSuccessState) {
              final model = GetJoiningRequestByIDCubit.get(context).getJoiningRequestByIDModel;
              final selectedProgramsProvider =
              _SelectedProgramsProvider(model.programs.map((e) => e.program.id).toList());
              return Directionality(
                textDirection: TextDirection.rtl,
                child: Scaffold(
                  appBar: AppBar(
                    leading: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {

                        if (onBack != null) {
                          onBack!(); // 🔁 استدعاء الدالة لحتى تحدث الصفحة السابقة
                        }
                        Navigator.of(context).pop();
                      },
                    ),
                    title: const Text("الملف الشخصي", style: TextStyle(fontSize: 20)),
                    actions: [




                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Center(
                          child: Row(
                            children: [
                              if (model.status == 'pending')
                                BlocProvider(
                                  create: (BuildContext context) => RejectJoiningRequestCubit(),
                                  child: BlocConsumer<RejectJoiningRequestCubit, RejectJoiningRequestState>(
                                    listener: (context, state) {
                                      if (state is RejectJoiningRequestSuccessState) {
                                        Navigator.of(context).pop();
                                        final rejectModel = RejectJoiningRequestCubit.get(context).rejectJoiningRequestModel;
                                        if (rejectModel != null) {
                                          showTopLeftSnackbar(context, rejectModel.message);
                                        }
                                      } else if (state is RejectJoiningRequestErrorState) {
                                        showTopLeftSnackbar(context, '${state.error}', isError: true);
                                      }
                                    },
                                    builder: (context, state) {
                                      return Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: customButton(
                                          icon: Icons.close,
                                          text: ConstStrings.Refusal,
                                          color: Colors.white,
                                          textColor: Colors.red,
                                          iconColor: Colors.red,
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (_) => Directionality(
                                                textDirection: TextDirection.rtl,

                                                child: AlertDialog(
                                                  title: Text("تأكيد الرفض"),
                                                  content: Text("هل أنت متأكد من رفض الطلب؟"),
                                                  actions: [
                                                    Row(
                                                      children: [

                                                        TextButton(onPressed: () => Navigator.pop(context), child: Text("إلغاء")),
                                                        SizedBox(width: 30,),
                                                        ElevatedButton(
                                                          onPressed: () {
                                                            // Navigator.pop(context);
                                                            RejectJoiningRequestCubit.get(context).rejectJoiningRequest();
                                                          },
                                                          child: Text("تأكيد",
                                                            style: TextStyle(color: Colors.white),),
                                                          style: ElevatedButton.styleFrom(
                                                            backgroundColor: ConstColors.orange, // ✅ لون برتقالي
                                                          ),
                                                        ),],
                                                    ),


                                                  ],
                                                ),
                                              ),
                                            );

                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              const SizedBox(width: 8),
                              if (model.status == 'pending'||model.status == 'rejected')
                                BlocProvider(
                                  create: (_) => AcceptJoiningRequestCubit(),
                                  child: BlocConsumer<AcceptJoiningRequestCubit, AcceptJoiningRequestState>(
                                    listener: (context, state) {
                                      if (state is AcceptJoiningRequestSuccessState) {
                                        Navigator.of(context).pop();
                                        showTopLeftSnackbar(context, state.message);
                                      }


                                      else if (state is AcceptJoiningRequestSomeProgramsFullState) {
                                        Navigator.of(context).pop();

                                        // 🟡 استخرج البرامج المفتوحة فقط
                                        final selectedAvailablePrograms = selectedProgramsProvider.selectedProgramIds
                                            .where((id) => !state.fullPrograms.contains(
                                          model.programs.firstWhere((p) => p.program.id == id).program.name,
                                        ))
                                            .toList();

                                        final availableProgramNames = model.programs
                                            .where((p) => selectedAvailablePrograms.contains(p.program.id))
                                            .map((p) => p.program.name)
                                            .toList();

                                        showCustomDialog(
                                          customWidth: 400,
                                          customHeight: 350,
                                          context: context,
                                          title: state.message,
                                          contentBuilder: (_) => [
                                            Text('البرامج الممتلئة:'),
                                            const SizedBox(height: 8),
                                            Wrap(
                                              spacing: 8,
                                              children: state.fullPrograms.map((p) => Chip(label: Text(p))).toList(),
                                            ),
                                            const SizedBox(height: 12),
                                            Text(state.note),
                                            const SizedBox(height: 12),
                                            Text('البرامج التي سيتم قبول المستخدم فيها:'),
                                            const SizedBox(height: 8),
                                            Wrap(
                                              spacing: 8,
                                              children: availableProgramNames.map((p) => Chip(label: Text(p))).toList(),
                                            ),
                                          ],
                                          primaryButtonText: "نعم",
                                          primaryButtonIcon: Icons.check,
                                          primaryButtonAction: () {
                                            AcceptJoiningRequestCubit.get(context).acceptJoiningRequest(
                                              AcceptedPrograms: selectedAvailablePrograms,
                                              force: true,
                                            );
                                          },
                                          secondaryButtonText: "لا",
                                          secondaryButtonIcon: Icons.cancel,
                                          secondaryButtonAction: () {
                                            AcceptJoiningRequestCubit.get(context).acceptJoiningRequest(
                                              AcceptedPrograms: selectedProgramsProvider.selectedProgramIds,
                                              force: false,
                                            );
                                          },
                                        );
                                      }

                                      else if (state is AcceptJoiningRequestForceRejectedState) {
                                        Navigator.of(context).pop();

                                        showCustomDialog(
                                          customWidth: 400,
                                          customHeight: 300,
                                          context: context,
                                          title: 'هناك برامج ممتلئة',
                                          contentBuilder: (_) => [
                                            Text(state.message),
                                            const SizedBox(height: 8),
                                            Text(
                                              state.note?.trim().isNotEmpty == true
                                                  ? state.note!
                                                  : "لا توجد ملاحظة إضافية.",
                                              style: const TextStyle(color: Colors.black),
                                            ),
                                          ],

                                          primaryButtonText: "نعم",
                                          primaryButtonIcon: Icons.check,
                                          primaryButtonAction: () {
                                            print(selectedProgramsProvider.selectedProgramIds);

                                            AcceptJoiningRequestCubit.get(context).acceptJoiningRequest(
                                              AcceptedPrograms: selectedProgramsProvider.selectedProgramIds,
                                              force: true,
                                            );
                                          },
                                          secondaryButtonText: "لا",
                                          secondaryButtonIcon: Icons.cancel,
                                          secondaryButtonAction: () {
                                            AcceptJoiningRequestCubit.get(context).acceptJoiningRequest(
                                              AcceptedPrograms: selectedProgramsProvider.selectedProgramIds,
                                              force: false,
                                            );
                                          },
                                        );
                                      } else if (state is AcceptJoiningRequestErrorState) {
                                        Navigator.of(context).pop();
                                        showTopLeftSnackbar(context, state.error, isError: true);
                                      }
                                    },
                                    builder: (context, state) {
                                      return Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: customButton(
                                          icon: Icons.check,
                                          text: "قبول",
                                          color: Colors.white,
                                          iconColor: Colors.green,
                                          textColor: Colors.green,
                                          onPressed: () {
                                            List<int> selectedPrograms = [];

                                            showCustomDialog(
                                              customWidth: 400,
                                              customHeight: 300,
                                              context: context,
                                              title: "قبول الطلب في البرامج المتاحة",
                                              contentBuilder: (setStateDialog) {
                                                if (model.programs.isEmpty) {
                                                  return [Text("هل تريد قبول الطلب في التطوع العام؟",
                                                    style: TextStyle(fontSize: 18,
                                                        fontWeight: FontWeight.w600),),
                                                  ];
                                                }

                                                return [
                                                  Wrap(
                                                    spacing: 8,
                                                    children: model.programs.map((program) {
                                                      final isSelected = selectedPrograms.contains(program.program.id);
                                                      return FilterChip(
                                                        label: Text(program.program.name),
                                                        selected: isSelected,
                                                        onSelected: (selected) {
                                                          setStateDialog(() {
                                                            if (selected) {
                                                              selectedPrograms.add(program.program.id);
                                                            } else {
                                                              selectedPrograms.remove(program.program.id);
                                                            }
                                                          });
                                                        },
                                                      );
                                                    }).toList(),
                                                  ),
                                                ];
                                              },
                                              primaryButtonText: "تم",
                                              primaryButtonIcon: Icons.check,
                                              primaryButtonAction: () {
                                                AcceptJoiningRequestCubit.get(context).acceptJoiningRequest(
                                                  AcceptedPrograms: selectedPrograms,
                                                );
                                              },
                                              secondaryButtonText: "إلغاء",
                                              secondaryButtonIcon: Icons.cancel,
                                              secondaryButtonAction: () => Navigator.of(context).pop(),
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),

                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  // تابع باقي الكود كالمعتاد
                  body: ConditionalBuilder(
                    condition:  state is! GetJoiningRequestByIDLoadingState,
                    builder: (context) {
                      final model =GetJoiningRequestByIDCubit.get(context).getJoiningRequestByIDModel;
                      return SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            // //               // ✅ الصورة داخل بطاقة أنيقة
                            Card(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              elevation: 4,
                              child: Padding(
                                padding: const EdgeInsets.all(15),
                                child: Column(
                                  children: [

                                    LayoutBuilder(
                                      builder: (context, constraints) {
                                        return Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const SizedBox(width: 20),


                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(20),
                                                color: ConstColors.darkBlue,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(8.0),
                                                child: ClipRRect(
                                                  borderRadius: BorderRadius.circular(12),
                                                  child: (model.volunteer.personalImage != null && model.volunteer.personalImage.isNotEmpty)
                                                      ? Image.network(
                                                    model.volunteer.personalImage,
                                                    width: 140,
                                                    height: 140,
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context, error, stackTrace) {
                                                      // في حال الرابط موجود بس ما قدر يحمل الصورة (رابط غلط مثلًا)
                                                      return Image.asset(
                                                        'assets/images/freeProfail.jpg',
                                                        width: 140,
                                                        height: 140,
                                                        fit: BoxFit.cover,
                                                      );
                                                    },
                                                  )
                                                      : Image.asset(
                                                    // في حال الرابط أصلاً null أو فاضي
                                                    'assets/images/freeProfail.jpg',
                                                    width: 140,
                                                    height: 140,
                                                    fit: BoxFit.cover,
                                                  ),
                                                )
                                                ,
                                              ),
                                            ),

                                            const SizedBox(width: 50),
                                            // معلومات إضافية + الزر
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  const SizedBox(height: 20),

                                                  buildInfoRow(Icons.person, "الاسم الكامل",model.volunteer.firstName+model.volunteer.fatherName+model.volunteer.lastName),
                                                  const SizedBox(height: 20),
                                                  ElevatedButton.icon(
                                                    onPressed: () async {
                                                      final url = Uri.parse(model.volunteer.cv);
                                                      if (await canLaunchUrl(url)) {
                                                        await launchUrl(url);
                                                      }
                                                    },
                                                    icon: const Icon(Icons.attach_file),
                                                    label: const Text("عرض السيرة الذاتية"),
                                                    style: ElevatedButton.styleFrom(
                                                      foregroundColor: ConstColors.orange,
                                                      backgroundColor: ConstColors.gray,
                                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),



                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      buildInfoCard(
                                        title: "المعلومات الأساسية",
                                        icon: Icons.person,
                                        children: [
                                          // buildInfoRow(Icons.person, "الاسم", "Ahmad Ahmad Ahmad"),
                                          buildInfoRow(Icons.person_outline, "اسم الأم", model.volunteer.motherFullName),
                                          // buildInfoRow(Icons.email, "البريد الإلكتروني", model.),
                                          // buildInfoRow(Icons.phone, "رقم الهاتف",model.volunteer.),
                                          buildInfoRow(Icons.badge, "الجنس", model.volunteer.gender),
                                          buildInfoRow(Icons.date_range, "تاريخ الميلاد", model.volunteer.birthDate),
                                          buildInfoRow(Icons.cake, "العمر", model.volunteer.age),
                                          buildInfoRow(Icons.credit_card, "الرقم الوطني", model.volunteer.nationalId),
                                          buildInfoRow(Icons.home, "العنوان التفصيلي", model.volunteer.detailedAddress),
                                          buildInfoRow(Icons.location_city, "مكان الولادة", model.volunteer.placeOfBirth),

                                        ],
                                      ),
                                      const SizedBox(height: 20),
                                      buildInfoCard(
                                        title: "المهارات والخبرات",
                                        icon: Icons.star,
                                        children: [
                                          buildInfoRow(Icons.build, "المهارات", model.volunteer.skills),
                                          // buildInfoRow(Icons.work, "الخبرات السابقة", model.), // أو اتركها فاضية إذا ما بدك
                                        ],
                                      ),

                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    children: [
                                      buildInfoCard(
                                        title: "المؤهلات الدراسية",
                                        icon: Icons.school,
                                        children: [
                                          buildInfoRow(Icons.school, "المستوى التعليمي", model.volunteer.educationLevel),
                                          buildInfoRow(Icons.book, "الاختصاص", model.volunteer.specialization),
                                          buildInfoRow(Icons.school_outlined, "المجال الدراسي", model.volunteer.educationField),
                                          buildInfoRow(Icons.calendar_today, "السنة الدراسية", model.volunteer.studyYear),
                                        ],
                                      ),
                                      const SizedBox(height: 20),
                                      buildInfoCard(
                                        title: "معلومات إضافية",
                                        icon: Icons.info_outline,
                                        children: [
                                          buildInfoRow(Icons.health_and_safety, "الحالة الصحية", model.volunteer.healthStatus),
                                          buildInfoRow(Icons.coronavirus, "اسم المرض", model.volunteer.diseaseName),
                                          buildInfoRow(Icons.history, "مدة التطوع السابقة", model.volunteer.previousVolunteerDuration),
                                          buildInfoRow(Icons.access_time, "الأوقات المتاحة", model.volunteer.availableTime),
                                          buildInfoRow(Icons.menu_book, "نبذة عن المتطوع", model.volunteer.aboutYou),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),
                            buildInfoCard(
                              title: " سبب الانضمام لبرنامج آخر ",
                              icon: Icons.info_outline,
                              children: [
                                buildInfoRow(Icons.info_outline, "سبب الانضمام", model.joiningReason),
                              ],
                            ),
                            const SizedBox(height: 20),
                            buildInfoCard(
                              title: " حالة المتطوع في الجمعية ",
                              icon: Icons.info_outline,
                              children: [
                                buildInfoRow(Icons.info_outline, "حالة المتطوع", model.volunteer.status),
                              ],
                            ),
                            if (model.volunteer.status !='نشط' && model.volunteer.removalReason != null )
                              ...[

                                const SizedBox(height: 20),
                                buildInfoCard(
                                  title: " سبب إزالة المتطوع ",
                                  icon: Icons.warning_amber_outlined,
                                  children: [
                                    buildInfoRow(Icons.warning_amber_outlined, "سبب الإزالة", model.volunteer.removalReason!),
                                  ],
                                ),
                              ],


                            if (model.programs.isNotEmpty&&(model.status == 'pending'||model.status == 'rejected'))
                              ...[
                                const SizedBox(height: 20),
                                buildInfoCard(
                                  title: "البرامج المراد الانضمام اليها",
                                  icon: Icons.list_alt,
                                  children: model.programs.map((program) {
                                    return buildInfoRow(
                                        Icons.check_circle_outline,
                                        program.program.name,
                                        ''
                                      // "المتطوعين: ${program.actualVolunteers ?? 0}/${program.maxVolunteers ?? 'غير محدد'}",
                                    );
                                  }).toList(),
                                ),
                              ],
                            if (model.programs.isNotEmpty&&model.status == 'accepted')
                              ...[
                                const SizedBox(height: 20),
                                buildInfoCard(
                                  title: "البرامج التي تم الانضمام اليها",
                                  icon: Icons.list_alt,
                                  children: model.programs.map((program) {
                                    return buildInfoRow(
                                        Icons.check_circle_outline,
                                        program.program.name,
                                        ''
                                      // "المتطوعين: ${program.actualVolunteers ?? 0}/${program.maxVolunteers ?? 'غير محدد'}",
                                    );
                                  }).toList(),
                                ),
                              ],




                          ],
                        ),
                      );
                    },
                    fallback:(contex)=>Center(child: CircularProgressIndicator(color: ConstColors.darkBlue ,)) ,


                  ),

                ),
              );
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          }


      ),
    );
  }




}



class _SelectedProgramsProvider extends ChangeNotifier {
  List<int> selectedProgramIds = [];

  _SelectedProgramsProvider(List<int> initialPrograms) {
    selectedProgramIds = List.from(initialPrograms);
  }

  void toggleProgram(int id) {
    if (selectedProgramIds.contains(id)) {
      selectedProgramIds.remove(id);
    } else {
      selectedProgramIds.add(id);
    }
    notifyListeners();
  }
}

