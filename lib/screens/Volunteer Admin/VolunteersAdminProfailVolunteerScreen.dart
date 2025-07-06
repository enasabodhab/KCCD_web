import 'package:flutter/material.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class VolunteerAdminProfailVolunteerScreen extends StatelessWidget {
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

  const VolunteerAdminProfailVolunteerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        appBar: AppBar(

        ),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView(
                children: [
                  // ResponsiveRowColumn(
                  //   layout: MediaQuery.of(context).size.width < 1000
                  //       ? ResponsiveRowColumnType.COLUMN
                  //       : ResponsiveRowColumnType.ROW,
                  //   rowSpacing: 16,
                  //   columnSpacing: 16,
                  //   children: [
                  //     ResponsiveRowColumnItem(
                  //       rowFlex: 1,
                  //       child: Column(
                  //         children: [
                  //           buildCardInformation(ConstStrings.PersonalInformation, [
                  //             infoRowDouble(Icons.person, ConstStrings.fullname+" :", "رانيا الطير",
                  //                 Icons.person,ConstStrings.Gender+ " :", "انثى",context),
                  //             // infoRowDouble(Icons.heart_broken_outlined, ConstStrings.healthStatuOfMother+" :", "جيدة",
                  //             //     Icons.numbers,ConstStrings.NationalIDforMother+ " :", "0987654321",context),
                  //             // infoRowDouble(Icons.person,ConstStrings.FatherName+ " :" , " محمد العبد الله",
                  //             //     Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather+" :", "جيدة",context),
                  //             infoRowDouble(Icons.badge, ConstStrings.age+" :", "20 ",
                  //                 null," ", " ",context),
                  //
                  //
                  //           ]),
                  //           buildCardInformation(ConstStrings.ContactInformation, [
                  //             SizedBox(height: 20,),
                  //
                  //             infoRowDouble(Icons.email_outlined, ConstStrings.enterYourEmail+" :", "vol@gmail.com",
                  //                 Icons.call,ConstStrings.ContactNumber+ " :", "09876543",context),
                  //             // SizedBox(height: 40,),
                  //
                  //           ]),
                  //
                  //         ],
                  //       ),
                  //     ),
                  //     ResponsiveRowColumnItem(
                  //       rowFlex: 1,
                  //       child: Column(
                  //         children: [
                  //           buildCardInformation(ConstStrings.QualificationsAndExperience, [
                  //
                  //             infoRowDouble(Icons.school,ConstStrings.EducationalQualifications+ " :", "اجازة في العلوم الحيوية",
                  //                 Icons.task, ConstStrings.Experiences+" :", "اجازة في العلوم الحيوية",context),
                  //             infoRowDouble(Icons.task, ConstStrings.Skills+" :", "اجازة في العلوم الحيوية",
                  //                 null," ", " ",context),
                  //
                  //
                  //           ]),
                  //
                  //           buildCardInformation(ConstStrings.HousingInformation, [
                  //             SizedBox(height: 20,),
                  //
                  //
                  //             infoRowDouble(Icons.location_on,ConstStrings.PlaceOfResidence+ " :", "الكسوة - الشارع العام",
                  //                 Icons.location_on,ConstStrings.sector+ " :", "2",context),
                  //             // infoRowDouble(Icons.house_outlined,ConstStrings.HousingStatus+ " :", "جيدة",
                  //             //     Icons.house_outlined,ConstStrings.NatureHfHousing+ " :", "إيجار",context),
                  //             // SizedBox(height: 90,),
                  //
                  //
                  //           ]),
                  //         ],
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  Row(
                    children: [
                      Expanded(
                        child: buildInfoCard(
                          title: "المعلومات الأساسية",
                          icon: Icons.person,
                          children: [
                            buildInfoRow(Icons.person, "الاسم", name),
                            buildInfoRow(Icons.email, "البريد الإلكتروني", email),
                            buildInfoRow(Icons.phone, "رقم الهاتف", phone),
                            buildInfoRow(Icons.work, "القطاع", sector),
                            buildInfoRow(Icons.work, "القطاع", sector),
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
                                buildInfoRow(Icons.library_books, "المؤهلات", qualifications),
                              ],
                            ),
                            const SizedBox(height: 20),

                            buildInfoCard(
                              title: "معلومات إضافية",
                              icon: Icons.info,
                              children: [
                                buildInfoRow(Icons.home, "عنوان السكن", address),
                                buildInfoRow(
                                    Icons.volunteer_activism, "المجال التطوعي", volunteerField),
                              ],
                            ),
                          ],

                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  buildInfoCard(
                    title: "المهارات والخبرات",
                    icon: Icons.star,
                    children: [
                      buildInfoRow(Icons.build, "المهارات", skills),
                      buildInfoRow(
                          Icons.work_history, "الخبرات السابقة", experiences),
                    ],
                  ),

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

                  const SizedBox(height: 80), // مسافة قبل زر التعديل
                ],
              ),
            ),
            // ✅ زر تعديل ثابت بأسفل اليسار
            // Positioned(
            //   bottom: 16,
            //   left: 16,
            //   child: customButton(
            //     textColor:  Colors.white,
            //     iconColor:  Colors.white,
            //     color: ConstColors.orange,
            //     onPressed: (){
            //       Navigator.push(
            //         context,
            //         MaterialPageRoute(
            //           builder: (_) => SponsorshipAdminEditFamilyInformationForPrioritiesScreen(
            //             familyData: {
            //
            //               ConstStrings.MotherName: "رانيا الطير",
            //               ConstStrings.MaritalStatus: "أرملة",
            //               ConstStrings.healthStatuOfMother: "جيدة",
            //               ConstStrings.NationalIDforMother: "0987654321",
            //               ConstStrings.FatherName: "محمد العبد الله",
            //               ConstStrings.healthStatuOfFather: "جيدة",
            //               ConstStrings.NationalIDforFather: "1234567890",
            //               ConstStrings.Provider: "أحمد العبد الله",
            //               ConstStrings.ProviderKinship: "عم",
            //               ConstStrings.Guardian: "أحمد العبد الله",
            //
            //               ConstStrings.GuardianKinship: "عم",
            //
            //               ConstStrings.landlinePhoneNumber: "12345",
            //               ConstStrings.mobileNumberOfGuardian: "09876543",
            //               ConstStrings.PlaceOfResidence: "الكسوة - الشارع العام",
            //               ConstStrings.sector: "2",
            //               ConstStrings.HousingStatus: "جيدة",
            //               ConstStrings.NatureHfHousing:  "إيجار",
            //             },
            //             childrenData: [
            //               [
            //                 "أحمد", "ذكر", "10", "الصف الرابع", "مقبول",
            //               ],
            //               [
            //                 "أحمد", "ذكر", "10", "الصف الرابع", "مرفوض",
            //               ],
            //               [
            //                 "أحمد", "ذكر", "10", "الصف الرابع", "مقبول",
            //               ],
            //
            //             ],
            //           ),
            //         ),
            //       );
            //
            //     },
            //     text:ConstStrings.edit ,
            //     icon: Icons.edit,
            //   ),
            //
            // ),
          ],
        ),
      ),
    );
  }

  // // بطاقة المعلومات
  // Widget _buildInfoCard({
  //   required String title,
  //   required IconData icon,
  //   required List<Widget> children,
  // }) {
  //   return Card(
  //     child: Padding(
  //       padding: const EdgeInsets.all(16),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Row(
  //             children: [
  //               Icon(icon, color: ConstColors.orange),
  //               const SizedBox(width: 8),
  //               Text(
  //                 title,
  //                 style: const TextStyle(
  //                   fontSize: 18,
  //                   fontWeight: FontWeight.bold,
  //                   color: ConstColors.darkBlue,
  //                 ),
  //               ),
  //             ],
  //           ),
  //           const Divider(height: 20),
  //           ...children,
  //         ],
  //       ),
  //     ),
  //   );
  // }
  //
  // // صف معلومات فردي
  // Widget _buildInfoRow(IconData icon, String label, String value) {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 12),
  //     child: Row(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Icon(icon, size: 20, color: ConstColors.darkBlue),
  //         const SizedBox(width: 8),
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 label,
  //                 style: const TextStyle(
  //                   fontWeight: FontWeight.bold,
  //                   color: Colors.grey,
  //                 ),
  //               ),
  //               const SizedBox(height: 4),
  //               Text(
  //                 value,
  //                 style: const TextStyle(fontSize: 15),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
