import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/GetCheckListByID%20cubit/GetCheckListByID_state.dart';
import 'package:kccd_web/bloc/SubmitCheckList%20cubit/SubmitCheckList_cubit.dart';
import 'package:kccd_web/bloc/SubmitCheckList%20cubit/SubmitCheckList_state.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:kccd_web/models/GetCheckListByID_model.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../bloc/GetCheckList cubit/GetCheckList_cubit.dart';
import '../../bloc/GetCheckListByID cubit/GetCheckListByID_cubit.dart';
import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import 'SponsorshipAdminEditFamilyInformationForChecklistScreen.dart';

class SponsorshipAdminFamilyInformationForChecklistScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const SponsorshipAdminFamilyInformationForChecklistScreen({super.key,this.onBack});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: BlocProvider(
        create: (context) => GetCheckListByIDCubit()..getCheckListByID(),
        child: BlocBuilder<GetCheckListByIDCubit,GetCheckListByIDState>(
          builder: (context, state) {
            String localizeMotherHealthStatus(String? status) {
              switch (status?.trim()) {
                case 'سليم':
                  return 'سليمة';
                case 'متوفي':
                  return 'متوفية';
                case 'ذو إعاقة حركية':
                  return 'ذات إعاقة حركية';
                case 'كبير في السن':
                  return 'كبيرة في السن';
                case 'مريض مرض خطير':
                  return 'مريضة مرض خطير';
                case 'مريض مرض بسيط':
                  return 'مريضة مرض بسيط';
                default:
                  return status ?? '';
              }
            }
            String localizeMothercauseOfDeath(String? status) {
              switch (status?.trim()) {
                case 'شهيد':
                  return 'شهيدة';
                case 'وفاة طبيعية':
                  return 'وفاة طبيعية';

                default:
                  return status ?? '';
              }
            }
            if (state is GetCheckListByIDSuccessState) {
              final model = GetCheckListByIDCubit.get(context).getCheckListByIDModel;
              return Scaffold(
                appBar: AppBar(
                  title: const Text("ملف العائلة", style: TextStyle(fontSize: 20)),
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {

                      if (onBack != null) {
                        onBack!(); // 🔁 استدعاء الدالة لحتى تحدث الصفحة السابقة
                      }
                      Navigator.of(context).pop();
                    },
                  ),

                  actions: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Center(
                        child: Text(
                          ConstStrings.Classification+" : ${model!.classificationSnapshot} ",
                          style: TextStyle(fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                      ),
                    ),
                  ],

                ),
                body: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: ListView(
                        children: [
                          buildInfoCard(
                            title: 'معلومات الكشف ',
                            icon: Icons.info_outline,
                            children: [
                              buildInfoRow(Icons.task_outlined,'حالة الكشف', model.detectionStatus=="completed"?'مكتمل':model.detectionStatus),
                              buildInfoRow(
                                  Icons.date_range_outlined, 'تاريخ الكشف', model.detectionDate),
                              buildInfoRow(Icons.info_outline,"التصنيف", model.classificationSnapshot),
                              // buildInfoRow(Icons.info_outline,"سبب رفض العائلة", model.familyRejectionReasons.toString()),
                              // عرض أسباب الرفض بنفس تصميم الحقول الأخرى
                              if (model.classificationSnapshot == 'مرفوض' && model.familyRejectionReasons.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Icon(Icons.cancel, size: 20, color: ConstColors.darkBlue), // أيقونة مختلفة للرفض
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              "أسباب رفض العائلة:",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: model.familyRejectionReasons.map((reason) =>
                                                  Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: 2.0),
                                                    child: Text(
                                                      "• $reason",
                                                      style: const TextStyle(fontSize: 15),
                                                    ),
                                                  ),
                                              ).toList(),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              buildInfoRow(
                                  Icons.person, "اسم المتطوع الذي ادخل معلومات الطلب", model.activatedByUserName),
                              if(model.notes!= null)
                              buildInfoRow(Icons.note_alt_outlined, 'ملاحظات', model.notes),


                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: buildInfoCard(
                                  title: ConstStrings.FamilyInformation,
                                  icon: Icons.family_restroom,
                                  children: [
                                    buildInfoRow(Icons.numbers, 'رقم دفر العائلة', model.familyBookNumber.toString()),
                                    buildInfoRow(Icons.people_alt_outlined, ConstStrings.NumberOfChildren,
                                        model.numberOfChildren.toString()),

                                    const Divider(),

                                    // معلومات الأم
                                    if (model.mother != null) ...[
                                      buildInfoRow(Icons.person, ConstStrings.MotherName, model.mother!.threePartName),
                                      buildInfoRow(Icons.family_restroom, ConstStrings.MaritalStatus, model.mother!.maritalStatus ?? ''),
                                      buildInfoRow(
                                        Icons.heart_broken_outlined,
                                        ConstStrings.healthStatuOfMother,
                                        localizeMotherHealthStatus(model.mother!.healthStatus),
                                      ),
                                      if (model.mother!.healthStatus == 'متوفي')
                                        buildInfoRow(Icons.heart_broken_outlined, ConstStrings.causeOfDeath,
                                            localizeMothercauseOfDeath(model.mother!.causeOfDeath)),
                                      buildInfoRow(Icons.numbers, ConstStrings.NationalIDforMother, model.mother!.nationalNumber),
                                      const Divider(),
                                    ],

                                    // معلومات الأب
                                    if (model.father != null) ...[
                                      buildInfoRow(Icons.person, ConstStrings.FatherName, model.father!.threePartName),
                                      buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather,
                                          model.father!.healthStatus ?? ''),
                                      if (model.father!.healthStatus == 'متوفي')
                                        buildInfoRow(Icons.heart_broken_outlined, ConstStrings.causeOfDeath,
                                            model.father!.causeOfDeath ?? ''),
                                      buildInfoRow(Icons.numbers, ConstStrings.NationalIDforFather, model.father!.nationalNumber),
                                    ],

                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  children: [
                                    buildInfoCard(
                                      title: ConstStrings.ProviderAndGuardianInformation,
                                      icon: Icons.people_outline,
                                      children: [
                                        // معلومات الوصي (Trustee)
                                        if (model.trustee != null) ...[
                                          buildInfoRow(Icons.person, ConstStrings.Guardian, model.trustee!.threePartName),
                                          buildInfoRow(Icons.people_alt_outlined, ConstStrings.GuardianKinship,
                                              model.trustee!.relationshipType),
                                          buildInfoRow(Icons.heart_broken_outlined,'الحالة الصحية للوصي',
                                              model.trustee!.healthStatus ?? ''),

                                          buildInfoRow(Icons.numbers,"الرقم الوطني للوصي ", model.trustee!.nationalNumber),

                                        ],
                                        const Divider(),

                                        // معلومات المعيل (Sponsor)
                                        if (model.sponsor != null) ...[
                                          buildInfoRow(Icons.person, ConstStrings.Provider, model.sponsor!.threePartName),
                                          buildInfoRow(Icons.people_alt_outlined, ConstStrings.ProviderKinship,
                                              model.sponsor!.relationshipType),
                                          buildInfoRow(Icons.heart_broken_outlined, 'الحالة الصحية للمعيل',
                                              model.sponsor!.healthStatus ?? ''),

                                          buildInfoRow(Icons.numbers, "الرقم الوطني للمعيل ", model.sponsor!.nationalNumber),

                                        ],


                                      ],
                                    ),

                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          buildInfoCard(
                            title: ConstStrings.HousingInformation,
                            icon: Icons.house,
                            children: [
                              buildInfoRow(Icons.location_on, ConstStrings.PlaceOfResidence, model.address),
                              // buildInfoRow(Icons.location_city, ConstStrings.sector, model.sponsorshipRequest.sectorId.toString()),
                              buildInfoRow(Icons.house_outlined, ConstStrings.HousingStatus, model.housingCondition),
                              buildInfoRow(Icons.apartment, ConstStrings.NatureHfHousing, model.housingType),
                            ],
                          ),
                          const SizedBox(height: 30),
                          const Align(
                            alignment: Alignment.centerRight,
                            child: Text(ConstStrings.children, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
                                color: ConstColors.darkBlue)),
                          ),

                          const SizedBox(height: 12),
                          buildDynamicChildrenTable(
                            headers: [
                              headerCellForChildrenTable(ConstStrings.childName, Icons.person),
                              headerCellForChildrenTable('تاريخ الميلاد', Icons.date_range_outlined),
                              headerCellForChildrenTable(ConstStrings.age, Icons.date_range_outlined),
                              headerCellForChildrenTable('الحالة الدراسية', Icons.school),
                              headerCellForChildrenTable(ConstStrings.classroom, Icons.school),
                              headerCellForChildrenTable('حالة الموافقة', Icons.person),
                              // نضيف عمود أسباب الرفض فقط إذا كان هناك أطفال مرفوضين
                              if (model.children.any((child) => child.approvalStatus == 'rejected'))
                                headerCellForChildrenTable('سبب الرفض', Icons.cancel,width: 200),
                            ],
                            data: model.children.map((child) => {
                              'name': child.threePartName,
                              'BirthDate': child.birthDate,
                              'age': child.ageText,
                              'EducationStatus': child.educationStatus,
                              'Grade': child.grade,
                              'ApprovalStatus': child.approvalStatus == 'rejected' ? 'مرفوض' : 'مقبول',
                              'RejectionReasons': child.rejectionReasons.join('\n'),
                            }).toList(),
                            rowBuilder: (child) => [
                              cellForChildrenTable(child['name']!),
                              cellForChildrenTable(child['BirthDate']!),
                              cellForChildrenTable(child['age']!),
                              cellForChildrenTable(child['EducationStatus']!),
                              cellForChildrenTable(child['Grade']!),
                              cellForChildrenTable(child['ApprovalStatus']!),
                              // نعرض أسباب الرفض فقط إذا كان الطفل مرفوض
                              // if (child['ApprovalStatus'] == 'مرفوض')
                                SizedBox(
                                  width: 200,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      for (var reason in child['RejectionReasons']!.split('\n'))
                                      reason.isNotEmpty?
                                          Text(
                                            "• $reason",
                                            style: const TextStyle(fontSize: 12),
                                          ):Text(
                                        "_",
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          buildInfoCard(
                            title:   "المستندات المرفقة:",
                            icon: Icons.attach_file,
                            children:
                              model.documents.map((document) =>
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0), // مسافة 8 بين كل مستند
                                    child: ElevatedButton.icon(
                                      onPressed: () async {
                                        final url = Uri.parse(document.filePath);
                                        if (await canLaunchUrl(url)) {
                                          await launchUrl(url);
                                        }
                                      },
                                      icon: const Icon(Icons.attach_file),
                                      label: Text(document.title),
                                      style: ElevatedButton.styleFrom(
                                        foregroundColor: ConstColors.orange,
                                        backgroundColor: ConstColors.gray,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                    ),
                                  ),
                              ).toList(),


                          ),

                          const SizedBox(height: 80), // مسافة قبل زر التعديل
                        ],
                      ),
                    ),
                    // ✅ زر تعديل ثابت بأسفل اليسار
                    BlocProvider(
                          create: (context) => SubmitCheckListCubit(),
                          child: BlocConsumer<SubmitCheckListCubit,SubmitCheckListState>(
                            listener: (context, state) {
                              if (state is SubmitCheckListSuccessState) {
                                Navigator.of(context).pop();
                                showTopLeftSnackbar(context, SubmitCheckListCubit.get(context).submitCheckListModel!.message);
                              }
                              if (state is SubmitCheckListErrorState) {
                                showTopLeftSnackbar(context, state.error, isError: true);
                              }
                            },
                            builder: (context, state) {
                           return Positioned(
                             bottom: 16,
                             left: 16,
                             child: customButton(
                               textColor:  Colors.white,
                               iconColor:  Colors.white,
                               color: ConstColors.lightBloue,
                               onPressed: (){
                                 final _formKey = GlobalKey<FormState>();
                                 final NoteController = TextEditingController();

                                 showCustomDialog(
                                   customHeight: 350,
                                   customWidth: 350,
                                   context: context,
                                   title: " التحقق من العائلة",
                                   contentBuilder: (_) => [
                                     SingleChildScrollView(
                                       child: Form(
                                         key: _formKey,
                                         child: Column(
                                           crossAxisAlignment: CrossAxisAlignment.start,
                                           children: [
                                             const SizedBox(height: 6),
                                             Text(
                                               "يرجى إدخال الملاحظات :",
                                               style: TextStyle(color: Colors.grey[600]),
                                             ),
                                             const SizedBox(height: 40),


                                             inputFormFieldWithIcon(
                                                 label: "ملاحظات",
                                                 controller: NoteController,
                                                 icon: Icons.note_alt_outlined,
                                                 hint: "ملاحظات",

                                                 validator: (val) {
                                                   if (val == null || val.isEmpty) return "يرجى إدخال الملاحظات";
                                                   return null;

                                                 }
                                             ),

                                           ],
                                         ),
                                       ),
                                     ),
                                   ],
                                   primaryButtonText: "تأكيد",
                                   primaryButtonIcon: Icons.check,
                                   primaryButtonAction: () {
                                     if (_formKey.currentState!.validate()) {
                                       SubmitCheckListCubit.get(context).submitCheckList(
                                           Notes: NoteController.text);

                                     }

                                   },
                                   secondaryButtonText: "تجاهل",
                                   secondaryButtonIcon: Icons.cancel,
                                   secondaryButtonAction: () {
                                     Navigator.of(context).pop(); // فقط أغلق النافذة
                                   },
                                 );
                               },
                               text:' تم التحقق من العائلة  ' ,
                               icon: Icons.check,
                             ),

                           );
                            },

                          ),
                        ),
                    // // // Positioned(
                    // // //   bottom: 55,
                    // // //   left: 16,
                    // // //   child: customButton(
                    // // //     textColor:  Colors.white,
                    // // //     iconColor:  Colors.white,
                    // // //     color: ConstColors.orange,
                    // // //     onPressed: (){
                    // // //       Navigator.push(
                    // // //         context,
                    // // //         MaterialPageRoute(
                    // // //           builder: (_) => SponsorshipAdminEditFamilyInformationForChecklistScreen(
                    // // //             familyData: {
                    // // //
                    // // //               ConstStrings.MotherName: "رانيا الطير",
                    // // //               ConstStrings.MaritalStatus: "أرملة",
                    // // //               ConstStrings.healthStatuOfMother: "جيدة",
                    // // //               ConstStrings.NationalIDforMother: "0987654321",
                    // // //               ConstStrings.FatherName: "محمد العبد الله",
                    // // //               ConstStrings.healthStatuOfFather: "جيدة",
                    // // //               ConstStrings.NationalIDforFather: "1234567890",
                    // // //               ConstStrings.Provider: "أحمد العبد الله",
                    // // //               ConstStrings.ProviderKinship: "عم",
                    // // //               ConstStrings.Guardian: "أحمد العبد الله",
                    // // //
                    // // //               ConstStrings.GuardianKinship: "عم",
                    // // //
                    // // //               ConstStrings.landlinePhoneNumber: "12345",
                    // // //               ConstStrings.mobileNumberOfGuardian: "09876543",
                    // // //               ConstStrings.PlaceOfResidence: "الكسوة - الشارع العام",
                    // // //               ConstStrings.sector: "2",
                    // // //               ConstStrings.HousingStatus: "جيدة",
                    // // //               ConstStrings.NatureHfHousing:  "إيجار",
                    // // //             },
                    // // //             childrenData: [
                    // // //               [
                    // // //                 "أحمد", "ذكر", "10", "الصف الرابع",
                    // // //
                    // // //
                    // // //             ]],
                    // // //           ),
                    // // //         ),
                    // // //       );
                    // // //
                    // // //     },
                    // // //     text:"تعديل معلومات العائلة" ,
                    // // //     icon: Icons.edit,
                    // // //   ),
                    // // //
                    // // // )
                    // // Positioned(
                    // //   bottom: 55,
                    // //   left: 16,
                    // //   child: customButton(
                    // //     textColor: Colors.white,
                    // //     iconColor: Colors.white,
                    // //     color: ConstColors.orange,
                    // //     onPressed: () {
                    // //       Navigator.push(
                    // //         context,
                    // //         MaterialPageRoute(
                    // //           builder: (_) => SponsorshipAdminEditFamilyInformationForChecklistScreen(
                    // //             familyData: {
                    // //               ConstStrings.MotherName: model.mother?.threePartName ?? "",
                    // //               ConstStrings.MaritalStatus: model.mother?.maritalStatus ?? "",
                    // //               ConstStrings.healthStatuOfMother: model.mother?.healthStatus ?? "",
                    // //               ConstStrings.NationalIDforMother: model.mother?.nationalNumber ?? "",
                    // //               ConstStrings.FatherName: model.father?.threePartName ?? "",
                    // //               ConstStrings.healthStatuOfFather: model.father?.healthStatus ?? "",
                    // //               ConstStrings.NationalIDforFather: model.father?.nationalNumber ?? "",
                    // //               ConstStrings.Provider: model.sponsor?.threePartName ?? "",
                    // //               ConstStrings.ProviderKinship: model.sponsor?.relationshipType ?? "",
                    // //               ConstStrings.Guardian: model.trustee?.threePartName ?? "",
                    // //               ConstStrings.GuardianKinship: model.trustee?.relationshipType ?? "",
                    // //               ConstStrings.landlinePhoneNumber: "", // إذا كان عندك هذا الحقل في الموديل
                    // //               ConstStrings.mobileNumberOfGuardian: "", // إذا كان عندك هذا الحقل في الموديل
                    // //               ConstStrings.PlaceOfResidence: model.address,
                    // //               ConstStrings.sector: "", // إذا كان عندك هذا الحقل في الموديل
                    // //               ConstStrings.HousingStatus: model.housingCondition,
                    // //               ConstStrings.NatureHfHousing: model.housingType,
                    // //             },
                    // //             childrenData: model.children.map((child) => [
                    // //               child.threePartName,
                    // //               child.birthDate,
                    // //               child.age.toString(),
                    // //               child.educationStatus,
                    // //               child.grade,
                    // //               child.approvalStatus,
                    // //               child.rejectionReasons.join(", "),
                    // //             ]).toList(),
                    // //             documents: model.documents, // إضافة المستندات
                    // //           ),
                    // //         ),
                    // //       );
                    // //     },
                    // //     text: "تعديل معلومات العائلة",
                    // //     icon: Icons.edit,
                    // //   ),
                    // // )
                    // Positioned(
                    //   bottom: 55,
                    //   left: 16,
                    //   child: customButton(
                    //     textColor: Colors.white,
                    //     iconColor: Colors.white,
                    //     color: ConstColors.orange,
                    //     onPressed: () {
                    //       Navigator.push(
                    //         context,
                    //         MaterialPageRoute(
                    //           builder: (_) => SponsorshipAdminEditFamilyInformationForChecklistScreen(
                    //             familyData: {
                    //               // الحقول الحالية
                    //               ConstStrings.MotherName: model.mother?.threePartName ?? "",
                    //               ConstStrings.MaritalStatus: model.mother?.maritalStatus ?? "",
                    //               ConstStrings.healthStatuOfMother: model.mother?.healthStatus ?? "",
                    //               ConstStrings.NationalIDforMother: model.mother?.nationalNumber ?? "",
                    //               ConstStrings.FatherName: model.father?.threePartName ?? "",
                    //               ConstStrings.healthStatuOfFather: model.father?.healthStatus ?? "",
                    //               ConstStrings.NationalIDforFather: model.father?.nationalNumber ?? "",
                    //               ConstStrings.Provider: model.sponsor?.threePartName ?? "",
                    //               ConstStrings.ProviderKinship: model.sponsor?.relationshipType ?? "",
                    //               ConstStrings.Guardian: model.trustee?.threePartName ?? "",
                    //               ConstStrings.GuardianKinship: model.trustee?.relationshipType ?? "",
                    //               ConstStrings.landlinePhoneNumber: "",
                    //               ConstStrings.mobileNumberOfGuardian: "",
                    //               ConstStrings.PlaceOfResidence: model.address,
                    //               ConstStrings.sector: "",
                    //               ConstStrings.HousingStatus: model.housingCondition,
                    //               ConstStrings.NatureHfHousing: model.housingType,
                    //
                    //               // الحقول الجديدة
                    //               'numberOfChildren': model.numberOfChildren.toString(),
                    //               'familyBookNumber': model.familyBookNumber.toString(),
                    //               'providerHealthStatus': model.sponsor?.healthStatus ?? "",
                    //               'guardianHealthStatus': model.trustee?.healthStatus ?? "",
                    //               'motherCauseOfDeath': model.mother?.causeOfDeath ?? "",
                    //               'fatherCauseOfDeath': model.father?.causeOfDeath ?? "",
                    //             },
                    //             childrenData: model.children.map((child) => [
                    //               child.threePartName,
                    //               child.birthDate,
                    //               child.age.toString(),
                    //               child.educationStatus,
                    //               child.grade,
                    //               child.approvalStatus,
                    //               child.rejectionReasons.join(", "),
                    //             ]).toList(),
                    //             documents: model.documents,
                    //           ),
                    //         ),
                    //       );
                    //     },
                    //     text: "تعديل معلومات العائلة",
                    //     icon: Icons.edit,
                    //   ),
                    // )
                  ],
                ),
              );
            } else {
              return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue ,));
            }          },
        ),
      ),
    );
  }


}
