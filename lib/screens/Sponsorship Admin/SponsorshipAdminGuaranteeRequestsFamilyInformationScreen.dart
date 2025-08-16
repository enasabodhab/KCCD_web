import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/GetSponsorshipRequestByID%20cubit/GetSponsorshipRequestByID_cubit.dart';
import 'package:kccd_web/constant/strings.dart';
import '../../bloc/GetSponsorshipRequestByID cubit/GetSponsorshipRequestByID_state.dart';
import '../../component/card_component.dart';
import '../../constant/colors.dart';
import '../../models/FamilyinformationinthesponsorshipRequestsModel.dart';

class SponsorshipAdminGuaranteeRequestsFamilyInformationScreen extends StatelessWidget {
  final int requestId;
  const SponsorshipAdminGuaranteeRequestsFamilyInformationScreen({super.key, required this.requestId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetSponsorshipRequestByIDCubit()..getSponsorshipRequestByID(SponsorshipRequestByID: requestId),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            title: const Text("ملف العائلة", style: TextStyle(fontSize: 20)),
          ),
          body: BlocBuilder<GetSponsorshipRequestByIDCubit, GetSponsorshipRequestByIDState>(
            builder: (context, state) {
                if (state is GetSponsorshipRequestByIDSuccessState) {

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



                return   ConditionalBuilder(
                  condition:  state is! GetSponsorshipRequestByIDLoadingState,
                  builder: (context) {
                    final model =GetSponsorshipRequestByIDCubit.get(context).getSponsorshipRequestByIDModel;
                    return  Padding(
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
                                    buildInfoRow(Icons.person, ConstStrings.MotherName,model.sponsorshipRequest.familyMembers[0].threePartName),
                                    buildInfoRow(Icons.family_restroom, ConstStrings.MaritalStatus, model.sponsorshipRequest.familyMembers[0].maritalStatus??''),
                                    buildInfoRow(
                                      Icons.heart_broken_outlined,
                                      ConstStrings.healthStatuOfMother,
                                      localizeMotherHealthStatus(model.sponsorshipRequest.familyMembers[0].healthStatus),
                                    ),
                                    if (model.sponsorshipRequest.familyMembers[0].healthStatus=='متوفي')
                                    buildInfoRow(Icons.heart_broken_outlined, ConstStrings.causeOfDeath, localizeMothercauseOfDeath(model.sponsorshipRequest.familyMembers[0].causeOfDeath)),

                                    buildInfoRow(Icons.numbers, ConstStrings.NationalIDforMother, model.sponsorshipRequest.familyMembers[0].nationalNumber),
                                    const Divider(),
                                    buildInfoRow(Icons.person, ConstStrings.FatherName, model.sponsorshipRequest.familyMembers[1].threePartName),
                                    buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather, model.sponsorshipRequest.familyMembers[1].healthStatus??''),
                                    if (model.sponsorshipRequest.familyMembers[1].healthStatus=='متوفي')

                                    buildInfoRow(Icons.heart_broken_outlined, ConstStrings.causeOfDeath, model.sponsorshipRequest.familyMembers[1].causeOfDeath??''),

                                    buildInfoRow(Icons.numbers, ConstStrings.NationalIDforFather, model.sponsorshipRequest.familyMembers[1].nationalNumber??''),
                                    const Divider(),
                                    buildInfoRow(Icons.child_care, ConstStrings.NumberOfChildren, model.sponsorshipRequest.numberOfChildren.toString()),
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
                                        buildInfoRow(Icons.person, ConstStrings.Provider, model.sponsorshipRequest.sponsorName),
                                        buildInfoRow(Icons.people_alt_outlined, ConstStrings.ProviderKinship, model.sponsorshipRequest.sponsorRelationshipType),
                                        buildInfoRow(Icons.person, ConstStrings.Guardian, model.sponsorshipRequest.trusteeName),
                                        buildInfoRow(Icons.people_alt_outlined, ConstStrings.GuardianKinship,model.sponsorshipRequest.trusteeRelationshipType),
                                      ],
                                    ),
                                    const SizedBox(height: 20),
                                    buildInfoCard(
                                      title: ConstStrings.ContactInformation,
                                      icon: Icons.phone,
                                      children: [
                                        buildInfoRow(Icons.phone, ConstStrings.landlinePhoneNumber,model.sponsorshipRequest.landLineNumber??'لا يوجد'),
                                        buildInfoRow(Icons.call, ConstStrings.mobileNumberOfGuardian, model.sponsorshipRequest.userPhoneNumber),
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
                              buildInfoRow(Icons.location_on, ConstStrings.PlaceOfResidence, model.sponsorshipRequest.address),
                              buildInfoRow(Icons.location_city, ConstStrings.sector, model.sponsorshipRequest.sectorId.toString()),
                              buildInfoRow(Icons.house_outlined, ConstStrings.HousingStatus, model.sponsorshipRequest.housingCondition),
                              buildInfoRow(Icons.apartment, ConstStrings.NatureHfHousing, model.sponsorshipRequest.housingType),
                            ],
                          ),
                          const SizedBox(height: 80),
                        ],
                      ),
                    );
                  },
                  fallback:(contex)=>Center(child: CircularProgressIndicator(color: ConstColors.darkBlue ,)) ,


                );



              }
                else {
                  return const Center(child: CircularProgressIndicator());
                }

            },
          ),
        ),
      ),
    );
  }
}