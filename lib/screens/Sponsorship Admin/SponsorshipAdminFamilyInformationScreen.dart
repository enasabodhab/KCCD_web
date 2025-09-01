import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/component/components.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:kccd_web/models/GetFamilyByID_model.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../bloc/GetFamilyByID cubit/GetFamilyByID_cubit.dart';
import '../../bloc/GetFamilyByID cubit/GetFamilyByID_state.dart';
import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import 'SponsorshipAdminEditFamilyInformationScreen.dart';

class SponsorshipAdminFamilyInformationScreen extends StatelessWidget {
  const SponsorshipAdminFamilyInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Directionality(
      textDirection: TextDirection.rtl,

      child: BlocProvider(
        create: (context) => GetFamilyByIDCubit()..getFamilyByID(),
        child: BlocBuilder<GetFamilyByIDCubit,GetFamilyByIDState>(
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
            if (state is GetFamilyByIDSuccessState) {
              final model = GetFamilyByIDCubit.get(context).getFamilyByIDModel;
              // استخدمي الـ extension على model.family
              final mother = model!.family.mother;
              final father = model.family.father;
              final trustee = model.family.trustee;
              final sponsor = model.family.sponsor;
              return Scaffold(
                appBar: AppBar(
                  title: const Text("ملف العائلة", style: TextStyle(fontSize: 20)),

                  actions: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Center(
                        child: Text(
                          ConstStrings.TotalBalance+" : ${model!.family.totalBalance} ",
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

                          const SizedBox(height: 20),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: buildInfoCard(
                                  title: ConstStrings.FamilyInformation,
                                  icon: Icons.family_restroom,
                                  children: [
                                    buildInfoRow(Icons.numbers, ConstStrings.Classification, model.family.classification),
                                    buildInfoRow(Icons.people_alt_outlined, ConstStrings.NumberOfChildren,
                                        model.family.numberOfChildren.toString()),

                                    const Divider(),

                                    // معلومات الأم
                                    if (mother != null) ...[
                                      buildInfoRow(Icons.person, ConstStrings.MotherName, mother.threePartName),
                                      buildInfoRow(Icons.family_restroom, ConstStrings.MaritalStatus, mother.maritalStatus ?? ''),
                                      buildInfoRow(
                                        Icons.heart_broken_outlined,
                                        ConstStrings.healthStatuOfMother,
                                        localizeMotherHealthStatus(mother.healthStatus),
                                      ),
                                      if (mother.healthStatus == 'متوفي')
                                        buildInfoRow(Icons.heart_broken_outlined, ConstStrings.causeOfDeath,
                                            localizeMothercauseOfDeath(mother.causeOfDeath)),
                                      buildInfoRow(Icons.numbers, ConstStrings.NationalIDforMother, mother.nationalNumber),
                                      const Divider(),
                                    ],

                                    // معلومات الأب
                                    if (father != null) ...[
                                      buildInfoRow(Icons.person, ConstStrings.FatherName, father.threePartName),
                                      buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather,
                                          father.healthStatus ?? ''),
                                      if (father.healthStatus == 'متوفي')
                                        buildInfoRow(Icons.heart_broken_outlined, ConstStrings.causeOfDeath,
                                            father.causeOfDeath ?? ''),
                                      buildInfoRow(Icons.numbers, ConstStrings.NationalIDforFather, father.nationalNumber),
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
                                        // معلومات الوصي
                                        if (trustee != null) ...[
                                          buildInfoRow(Icons.person, ConstStrings.Guardian, trustee.threePartName),
                                          buildInfoRow(Icons.people_alt_outlined, ConstStrings.GuardianKinship,
                                              trustee.relationshipType),
                                          buildInfoRow(Icons.heart_broken_outlined,'الحالة الصحية للوصي',
                                              trustee.healthStatus ?? ''),
                                          buildInfoRow(Icons.numbers,"الرقم الوطني للوصي ", trustee.nationalNumber),
                                        ],
                                        const Divider(),

                                        // معلومات المعيل
                                        if (sponsor != null) ...[
                                          buildInfoRow(Icons.person, ConstStrings.Provider, sponsor.threePartName),
                                          buildInfoRow(Icons.people_alt_outlined, ConstStrings.ProviderKinship,
                                              sponsor.relationshipType),
                                          buildInfoRow(Icons.heart_broken_outlined, 'الحالة الصحية للمعيل',
                                              sponsor.healthStatus ?? ''),
                                          buildInfoRow(Icons.numbers, "الرقم الوطني للمعيل ", sponsor.nationalNumber),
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
                              buildInfoRow(Icons.location_on, ConstStrings.PlaceOfResidence, model.family.address),
                              // buildInfoRow(Icons.location_city, ConstStrings.sector, model.sponsorshipRequest.sectorId.toString()),
                              buildInfoRow(Icons.house_outlined, ConstStrings.HousingStatus, model.family.housingCondition),
                              buildInfoRow(Icons.apartment, ConstStrings.NatureHfHousing, model.family.housingType),
                            ],
                          ),
                          const SizedBox(height: 20),
                          buildInfoCard(
                            title: ConstStrings.ContactNumber,
                            icon: Icons.house,
                            children: [
                              buildInfoRow(Icons.phone, 'رقم الموبايل للوصي', model.family.userPhoneNumber),
                              buildInfoRow(Icons.phone, 'رقم الهاتف', model.family.landLineNumber),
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
                              headerCellForChildrenTable(ConstStrings.Gender, Icons.person),
                              headerCellForChildrenTable('الحالة الصحية', Icons.heart_broken_outlined),

                              headerCellForChildrenTable('الحالة الدراسية', Icons.school),
                              headerCellForChildrenTable(ConstStrings.classroom, Icons.school),
                              headerCellForChildrenTable('حالة الموافقة', Icons.person),

                            ],
                            data: model.family.children.map((child) => {
                              'name': child.threePartName,
                              'BirthDate': child.birthDate,
                              'age': child.ageText,
                              'Gender': child.gender,
                              'HealthStatus': child.healthStatus,


                              'EducationStatus': child.educationStatus,
                              'Grade': child.grade,
                              'ApprovalStatus': child.approvalStatus == 'rejected' ? 'مرفوض' : 'مقبول',
                            }).toList(),
                            rowBuilder: (child) => [
                              cellForChildrenTable(child['name']!),
                              cellForChildrenTable(child['BirthDate']!),
                              cellForChildrenTable(child['age']!),
                              cellForChildrenTable(child['Gender']!),
                              cellForChildrenTable(child['HealthStatus']!),
                              cellForChildrenTable(child['EducationStatus']!),
                              cellForChildrenTable(child['Grade']!),
                              cellForChildrenTable(child['ApprovalStatus']!),

                            ],
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          buildInfoCard(
                            title:   "المستندات المرفقة:",
                            icon: Icons.attach_file,
                            children:
                            model.family.documents.map((document) =>
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0), // مسافة 8 بين كل مستند
                                  child: ElevatedButton.icon(
                                    onPressed: () async {
                                      final url = Uri.parse(document.fileUrl);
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

