import 'package:flutter/material.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import 'SponsorshipAdminEditFamilyInformationForPrioritiesScreen.dart';

class SponsorshipAdminProfailVolunteerScreen extends StatelessWidget {
  final String name = "أحمد محمد";
  final String email = "ahmed@gmail.com";
  final String phone = "0987654321";
  final String sector = " 1";
  final String qualifications =
      "بكالوريوس في علوم الحاسوب, ماجستير في الذكاء الاصطناعي";
  final String skills = "برمجة Flutter, إدارة المشاريع, التصميم الجرافيكي";
  final String address = "دمشق - المزة - شارع الجامعة";
  final String experiences =
      "مطور Flutter في شركة X (2020-2022)\nمدير مشاريع في شركة Y (2022-2023)";
  final String volunteerField = "دورات الكبار";
  const SponsorshipAdminProfailVolunteerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        appBar: AppBar(
          title: const Text("الملف الشخصي للمتطوع", style: TextStyle(fontSize: 20)),

        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                                    child:
                                    // ('model.personalImageUrl' != null && 'model.personalImageUrl.isNotEmpty')
                                    //     ? Image.network(
                                    //   model.personalImageUrl,
                                    //   width: 140,
                                    //   height: 140,
                                    //   fit: BoxFit.cover,
                                    //   errorBuilder: (context, error, stackTrace) {
                                    //     // في حال الرابط موجود بس ما قدر يحمل الصورة (رابط غلط مثلًا)
                                    //     return Image.asset(
                                    //       'assets/images/freeProfail.jpg',
                                    //       width: 140,
                                    //       height: 140,
                                    //       fit: BoxFit.cover,
                                    //     );
                                    //   },
                                    // )
                                    //     :
                                    Image.asset(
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

                                    buildInfoRow(Icons.person, "الاسم الكامل",'model.fullName'),
                                    const SizedBox(height: 20),
                                    ElevatedButton.icon(
                                      onPressed: () async {
                                        final url = Uri.parse('model.cvUrl');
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
                            buildInfoRow(Icons.person_outline, "اسم الأم", 'model.motherFullName'),
                            // buildInfoRow(Icons.email, "البريد الإلكتروني", model.),
                            buildInfoRow(Icons.phone, "رقم الهاتف",'model.phoneNumber'),
                            buildInfoRow(Icons.badge, "الجنس", 'model.gender'),
                            buildInfoRow(Icons.date_range, "تاريخ الميلاد",' model.birthDate'),
                            buildInfoRow(Icons.cake, "العمر", 'model.age'),
                            buildInfoRow(Icons.credit_card, "الرقم الوطني", 'model.nationalId'),
                            buildInfoRow(Icons.home, "العنوان التفصيلي", 'model.detailedAddress'),
                            buildInfoRow(Icons.location_city, "مكان الولادة",' model.placeOfBirth'),

                          ],
                        ),
                        const SizedBox(height: 20),
                        buildInfoCard(
                          title: "المهارات والخبرات",
                          icon: Icons.star,
                          children: [
                            buildInfoRow(Icons.build, "المهارات", 'model.skills'),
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
                            buildInfoRow(Icons.school, "المستوى التعليمي",' model.educationLevel'),
                            buildInfoRow(Icons.book, "الاختصاص", 'model.specialization'),
                            buildInfoRow(Icons.school_outlined, "المجال الدراسي", 'model.educationField'),
                            buildInfoRow(Icons.calendar_today, "السنة الدراسية",' model.studyYear'),
                          ],
                        ),
                        const SizedBox(height: 20),
                        buildInfoCard(
                          title: "معلومات إضافية",
                          icon: Icons.info_outline,
                          children: [
                            buildInfoRow(Icons.health_and_safety, "الحالة الصحية",' model.healthStatus'),
                            buildInfoRow(Icons.coronavirus, "اسم المرض", 'model.diseaseName'),
                            buildInfoRow(Icons.history, "مدة التطوع السابقة", 'model.previousVolunteerDuration'),
                            buildInfoRow(Icons.access_time, "الأوقات المتاحة", 'model.availableTime'),
                            buildInfoRow(Icons.menu_book, "نبذة عن المتطوع", 'model.aboutYou'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),



              // if (model.programs.isNotEmpty)
              //   ...[
              //     const SizedBox(height: 20),
              //     buildInfoCard(
              //       title: "البرامج المراد الانضمام اليها",
              //       icon: Icons.list_alt,
              //       children: model.programs.map((program) {
              //         return buildInfoRow(
              //             Icons.check_circle_outline,
              //             program.name,
              //             ''
              //           // "المتطوعين: ${program.actualVolunteers ?? 0}/${program.maxVolunteers ?? 'غير محدد'}",
              //         );
              //       }).toList(),
              //     ),
              //   // ],
              //
              // if (model.rejection_reason != null && model.rejection_reason.isNotEmpty )
              //   ...[
              //     const SizedBox(height: 20),
              //     buildInfoCard(
              //       title: " سبب رفض الطلب ",
              //       icon: Icons.warning_amber_outlined,
              //       children: [
              //         buildInfoRow(Icons.warning_amber_outlined, "سبب الرفض", model.rejection_reason),
              //       ],
              //     ),
              //   ],


              const SizedBox(height: 30),
              const Align(
                alignment: Alignment.centerRight,
                child: Text('المهام التطوعية المنجزة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
                    color: ConstColors.darkBlue)),
              ),
              const SizedBox(height: 12),
              buildDynamicChildrenTable(
                headers: [

                  headerCellForChildrenTable(ConstStrings.TaskNumber, Icons.numbers),
                  headerCellForChildrenTable(ConstStrings.TaskName, Icons.task_outlined),

                  headerCellForChildrenTable(ConstStrings.TaskDescription, Icons.task_outlined),
                  headerCellForChildrenTable('تاريخ المهمة', Icons.date_range_outlined),

                  headerCellForChildrenTable(ConstStrings.TaskStatus, Icons.help_outline),
                  // headerCellForChildrenTable(ConstStrings.AdmissionStatus, Icons.help_outline),
                ],
                data: [



                  {
                    'number': '1',
                    'task': 'كشف',
                    'age': 'اجراء شف لطلبات الكفالة',
                    'grade': '01/01/2025',

                    'status': 'غير منفذة',

                  },
                  {
                    'number': '1',
                    'task': 'كشف',
                    'age': 'اجراء شف لطلبات الكفالة',
                    'grade': '01/01/2025',

                    'status': 'غير منفذة',

                  },    {
                    'number': '1',
                    'task': 'كشف',
                    'age': 'اجراء شف لطلبات الكفالة',
                    'grade': '01/01/2025',

                    'status': 'غير منفذة',

                  },


                ],
                rowBuilder: (child) => [
                  cellForChildrenTable(child['number']!),
                  cellForChildrenTable(child['task']!),

                  cellForChildrenTable(child['age']!),
                  cellForChildrenTable(child['grade']!),
                  cellForChildrenTable(child['status']!,color: child['status']=='منفذة' ?Colors.green :Colors.red),


                ],
              ),

              const SizedBox(height: 80),

            ],
          ),
        ),
      ),
    );
  }


}
