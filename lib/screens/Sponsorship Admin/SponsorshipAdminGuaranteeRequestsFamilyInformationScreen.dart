import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/constant/strings.dart';
import '../../bloc/FamilyinformationinthesponsorshipRequests/GetFamilyByIdCubit.dart';
import '../../bloc/FamilyinformationinthesponsorshipRequests/GetFamilyByIdState.dart';
import '../../component/card_component.dart';
import '../../models/FamilyinformationinthesponsorshipRequestsModel.dart';

class SponsorshipAdminGuaranteeRequestsFamilyInformationScreen extends StatelessWidget {
  final int familyId;
  const SponsorshipAdminGuaranteeRequestsFamilyInformationScreen({super.key, required this.familyId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetFamilyByIdCubit()..fetchFamilyById(familyId),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            title: const Text("ملف العائلة", style: TextStyle(fontSize: 20)),
          ),
          body: BlocBuilder<GetFamilyByIdCubit, GetFamilyByIdState>(
            builder: (context, state) {
              if (state is GetFamilyByIdLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is GetFamilyByIdError) {
                return Center(child: Text(state.error));
              } else if (state is GetFamilyByIdSuccess) {
                final family = state.familyData.family;

                if (family == null) {
                  return const Center(child: Text("لا توجد بيانات للعائلة"));
                }

                // البحث عن الأم والأب بطريقة أكثر أماناً
                final mother = family.familyMembers?.firstWhere(
                      (m) => m.relationshipType == "الأم",
                  orElse: () => FamilyMember(),
                );

                final father = family.familyMembers?.firstWhere(
                      (m) => m.relationshipType == "الأب",
                  orElse: () => FamilyMember(),
                );

                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: buildInfoCard(
                              title: ConstStrings.FamilyInformation,
                              icon: Icons.family_restroom,
                              children: [
                                buildInfoRow(Icons.person, ConstStrings.MotherName, mother?.threePartName ?? 'غير معروف'),
                                buildInfoRow(Icons.family_restroom, ConstStrings.MaritalStatus, mother?.maritalStatus ?? 'غير معروف'),
                                buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfMother, mother?.healthStatus ?? 'غير معروف'),
                                buildInfoRow(Icons.numbers, ConstStrings.NationalIDforMother, mother?.nationalNumber ?? 'غير معروف'),
                                const Divider(),
                                buildInfoRow(Icons.person, ConstStrings.FatherName, father?.threePartName ?? 'غير معروف'),
                                buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather, father?.healthStatus ?? 'غير معروف'),
                                buildInfoRow(Icons.numbers, ConstStrings.NationalIDforFather, father?.nationalNumber ?? 'غير معروف'),
                                const Divider(),
                                buildInfoRow(Icons.child_care, ConstStrings.NumberOfChildren, family.numberOfChildren?.toString() ?? '0'),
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
                                    buildInfoRow(Icons.person, ConstStrings.Provider, family.trusteeName ?? 'غير معروف'),
                                    buildInfoRow(Icons.people_alt_outlined, ConstStrings.ProviderKinship, 'غير معروف'),
                                    buildInfoRow(Icons.person, ConstStrings.Guardian, family.trusteeName ?? 'غير معروف'),
                                    buildInfoRow(Icons.people_alt_outlined, ConstStrings.GuardianKinship, 'غير معروف'),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                buildInfoCard(
                                  title: ConstStrings.ContactInformation,
                                  icon: Icons.phone,
                                  children: [
                                    buildInfoRow(Icons.phone, ConstStrings.landlinePhoneNumber, family.landLineNumber ?? 'غير معروف'),
                                    buildInfoRow(Icons.call, ConstStrings.mobileNumberOfGuardian, family.userPhoneNumber ?? 'غير معروف'),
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
                          buildInfoRow(Icons.location_on, ConstStrings.PlaceOfResidence, family.address ?? 'غير معروف'),
                          buildInfoRow(Icons.location_city, ConstStrings.sector, family.sectorId?.toString() ?? 'غير معروف'),
                          buildInfoRow(Icons.house_outlined, ConstStrings.HousingStatus, family.housingCondition ?? 'غير معروف'),
                          buildInfoRow(Icons.apartment, ConstStrings.NatureHfHousing, family.housingType ?? 'غير معروف'),
                        ],
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}