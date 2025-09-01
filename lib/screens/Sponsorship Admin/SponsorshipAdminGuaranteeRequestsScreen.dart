import 'dart:convert';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:kccd_web/Save_thing.dart';
import 'package:kccd_web/component/card_component.dart';
import 'package:kccd_web/component/dialog_component.dart';
import 'package:kccd_web/constant/strings.dart';

import '../../bloc/ActivateDetection cubit/ActivateDetection_cubit.dart';
import '../../bloc/ActivateDetection cubit/ActivateDetection_state.dart';
import '../../bloc/CreateFamilySponsorshipRequest cubit/CreateFamilySponsorshipRequest_cubit.dart';
import '../../bloc/CreateFamilySponsorshipRequest cubit/CreateFamilySponsorshipRequest_state.dart';
import '../../bloc/GetAllSponsorshipRequests cubit/GetAllSponsorshipRequests_cubit.dart';
import '../../bloc/GetAllSponsorshipRequests cubit/GetAllSponsorshipRequests_state.dart';
import '../../bloc/SearchByNameOrNumber cubit/SearchByNameOrNumber_cubit.dart';
import '../../bloc/SearchByNameOrNumber cubit/SearchByNameOrNumber_state.dart';
import '../../component/components.dart';
import '../../constant/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'SponsorshipAdminGuaranteeRequestsFamilyInformationScreen.dart';

class SponsorshipAdminGuaranteeRequestsScreen extends StatefulWidget {
  @override
  State<SponsorshipAdminGuaranteeRequestsScreen> createState() => _SponsorshipAdminGuaranteeRequestsScreenState();
}

class _SponsorshipAdminGuaranteeRequestsScreenState extends State<SponsorshipAdminGuaranteeRequestsScreen> {

  final TextEditingController searchController = TextEditingController();

// 🟡 خريطة الحالات: ما يظهر في الواجهة مقابل ما يُرسل للـ API
  final Map<String, String?> statusOptions = {
    'الكل': null,
    'طلبات الكفالة': 'طلب كفالة',
    'الطلبات المرفوضة': 'عائلة مرفوضة',
    'الطلبات المقبولة': 'عائلة مقبولة',
  };

  String selectedStatusKey = 'الكل';

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      _filter();
    });
  }

  void _filter() {
    GetAllSponsorshipRequestsCubit.get(context).getAllSponsorshipRequests(
      status: statusOptions[selectedStatusKey],
    );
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

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          screenWidth >= 800
              ?Row(
            children: [
              Expanded(
                child: buildSearchField(
                  controller: searchController,
                  onChanged: (value) {
                  },
                ),
              ),
              SizedBox(width: 20),
              ElevatedButton.icon(

                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

                  backgroundColor: ConstColors.orange,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                ),
                onPressed: (){
                  shoActivateDetectionDialog(context);
                },
                icon:  Icon(Icons.upload_sharp, color: Colors.white),
                label:  Center(child: Text(ConstStrings.RaisedForExamination, style: TextStyle(color:Colors.white,
                    fontWeight: FontWeight.bold))),
              ),

              SizedBox(width: 20),
              ElevatedButton.icon(

                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

                  backgroundColor: ConstColors.darkBlue,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                ),
                onPressed: (){
                  // motherDialog();
                  showFamilyInformationWizard(context);
                },
                icon:  Icon(Icons.add, color: Colors.white),
                label:  Center(child: Text(ConstStrings.AddRequest, style: TextStyle(color:Colors.white,
                    fontWeight: FontWeight.bold))),
              ),



            ],
          )

              : Row(
            children: [
              Expanded(
                child: buildSearchField(
                  controller: searchController,
                  onChanged: (value) {
                  },
                ),
              ),
              SizedBox(width: 20),
              Tooltip(
                message: ConstStrings.RaisedForExamination,
                child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ConstColors.orange,
                      padding: EdgeInsets.symmetric(horizontal:  12 , vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      shoActivateDetectionDialog(context);
                    },
                    icon: const Icon(Icons.upload_sharp, color: Colors.white),
                    label: Text('')

                ),
              ),
              SizedBox(width: 20),
              Tooltip(
                message:ConstStrings.AddRequest,
                child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ConstColors.darkBlue,
                      padding: EdgeInsets.symmetric(horizontal:  10 , vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      showFamilyInformationWizard(context);
                    },
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: Text('')

                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              PopupMenuButton<String>(
                tooltip: "فلترة الحالة",
                onSelected: (String newKey) {
                  setState(() {
                    selectedStatusKey = newKey;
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
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
            ],
          ),
          SizedBox(height: 10),


          ListOfFamilies(),
        ],
      ),
    );


  }

  Widget ListOfFamilies(){
    return Expanded(
      child: BlocBuilder<GetAllSponsorshipRequestsCubit, GetAllSponsorshipRequestsState>(
        builder: (context, state) {
          return ConditionalBuilder(
            condition: state is GetAllSponsorshipRequestsSuccessState,
            builder: (context) {
              final cubit = GetAllSponsorshipRequestsCubit.get(context);
              final list = cubit.getAllSponsorshipRequestsModel.requests;

              if (list.isEmpty) {
                return const Center(child: Text("لا يوجد طلبات"));
              }

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(

                    maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع
                    mainAxisExtent: 200
                ),
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final item = list[index];

                  return Stack(
                    children: [
                      buildCardWithOutIcon(

                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 30
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              labeledText(ConstStrings.Guardian, item.trusteeName),
                              SizedBox(height: 10,),
                              labeledText(ConstStrings.Provider, item.sponsorName),
                              SizedBox(height: 10,),

                              labeledText(ConstStrings.NumberOfChildren,'${item.numberOfChildren }'),
                              SizedBox(height: 10,),




                            ],
                          ),
                        ),

                      )

                          .animate()
                          .fade(delay: (100 * index).ms, duration: 300.ms)
                          .scale(begin: Offset(0.95, 0.95)),
                      Positioned(
                        bottom: 20,
                        left: 20,
                        child: TextButton(
                          onPressed: () {
                            Navigat_To(context, SponsorshipAdminGuaranteeRequestsFamilyInformationScreen(requestId:item.requestID,));
                          },
                          child: Text(ConstStrings.Details,
                            // style: TextStyle(color:ConstColors.orange),
                          ),
                        ),
                      )
                    ],
                  );
                },
              );
            },
            fallback: (context) {
              if (state is GetAllSponsorshipRequestsLoadingState) {
                return const Center(
                    child:
                    CircularProgressIndicator(color: ConstColors.darkBlue));
              } else if (state is GetAllSponsorshipRequestsErrorState) {
                return Center(child: Text("حدث خطأ: ${state.error}"));
              }
              return const SizedBox();
            },
          );
        } ,
      ),
    );

  }


  void showFamilyInformationWizard(BuildContext context) {
    int currentStep = 0;
    final List<String> Relationship = ['الأخ', 'الأخت', 'الجد', 'الجدة',
      'العم', 'العمة', 'الخال', 'الخالة', 'قريب آخر'];

    // تعريف المابلات للتحويل بين القيم المعروضة والقيم المرسلة للAPI
    final Map<String, String> maritalStatusMap = {
      'متزوجة': 'متزوجة من الأب',
      'مطلقة': 'مطلقة',
      'أرملة': 'أرملة'
    };
    final Map<String, String> motherCauseOfDeathMap = {
      'شهيدة': 'شهيد',
      'وفاة طبيعية': 'وفاة طبيعية'
    };
    final Map<String, String> fatherCauseOfDeathMap = {
      'شهيد': 'شهيد',
      'وفاة طبيعية': 'وفاة طبيعية'
    };
    final Map<String, String> motherHealthStatusMap = {
    'سليمة': 'سليم',
    'ذات إعاقة حركية': 'ذو إعاقة حركية',
    'كبيرة في السن': 'كبير في السن',
    'مريضة مرض خطير': 'مريض مرض خطير',
    'مريضة مرض بسيط': 'مريض مرض بسيط',
    'متوفية': 'متوفي',
    };

    final Map<String, String> fatherHealthStatusMap = {
      'بحالة صحية جيدة': 'سليم',
      'ذو إعاقة حركية': 'ذو إعاقة حركية',
      'كبير في السن': 'كبير في السن',
      'مريض مرض خطير': 'مريض مرض خطير',
      'مريض مرض بسيط': 'مريض مرض بسيط',
      'متوفي': 'متوفي',

    };
    final Map<String, String> GuardianHealthStatusMap = {
      'بحالة صحية جيدة': 'سليم',
      'ذو إعاقة حركية': 'ذو إعاقة حركية',
      'كبير في السن': 'كبير في السن',
      'مريض مرض خطير': 'مريض مرض خطير',
      'مريض مرض بسيط': 'مريض مرض بسيط',

    };
    final Map<String, String> ProviderHealthStatusMap = {
      'بحالة صحية جيدة': 'سليم',
      'ذو إعاقة حركية': 'ذو إعاقة حركية',
      'كبير في السن': 'كبير في السن',
      'مريض مرض خطير': 'مريض مرض خطير',
      'مريض مرض بسيط': 'مريض مرض بسيط',

    };

    final List<String> sectors = [
      'الكسوة الجامع الكبير',
      'الكسوة ساحة الحكماء',
      'الكسوة حارة الصفير',
      'الكسوة حارة الفرن الآلي',
      'الكسوة حارة بيت الشيخ',
      'الكسوة حارة بيت الزهنان',
      'الكسوة حارة الجدارين',
      'الكسوة جامع علي',
      'الكسوة حارة منشرة سعيد',
      'الكسوة حارة أيوب',
      'الكسوة حارة فنصة',
      'الكسوة حارة النهر',
      'الكسوة الحارة الغربية',
      'الكسوة جامع أبو بكر',
      'الكسوة المنصورة',
      'الكسوة طريق خولة',
      'الكسوة وحدة المياه',
      'الكسوة طريق العشاق',
      'الكسوة جامع أنس',
      'الكسوة حارة الديراني',
      'الكسوة دوار الثوم',
      'الكسوة حارة حجازي',
      'الكسوة حارة الحلاق',
      'الكسوة حارة المؤسسة',
      'الكسوة الدوار الكبير',
      'الكسوة طريق الكعامات',
      'الكسوة مفرق الحرجلة',
      'الكسوة السكة',
      'الكسوة شراكس',
      'الكسوة شارع الاستراحات',
      'الكسوة رومينزا',
      'الكسوة شارع الباسل',
      'الكسوة مشفى الأماني',
      'الكسوة حديقة العبد',
      'الكسوة نازحين شمالية',
      'الكسوة نازحين غربية',
      'الكسوة حارة التربة'
    ];
    // متغيرات الحالة
    String selectedAnswerForMotherGuardian = '';
    String selectedAnswerForMotherProvider = '';
    String selectedAnswerForFatherGuardian = '';
    String selectedAnswerForFatherProvider = '';
    String selectedAnswerForGuardianProvider = '';
    String selectedAnswerProvider = '';

    String? selectedFamilyId;
    String searchQuery = '';

    // متغيرات التحكم بعرض الأسئلة والأقسام
    bool showFatherGuardianQuestion = true;
    bool showFatherProviderQuestion = true;
    bool showGuardianStep = true;
    bool showProviderStep = true;
    bool showProvider = false;
    bool showFatherName = true;
    bool showFamilySelectionError = false;

    // متغيرات سبب الوفاة
    String? motherCauseOfDeath;
    String? fatherCauseOfDeath;
    final TextEditingController motherCauseOfDeathController = TextEditingController();
    final TextEditingController fatherCauseOfDeathController = TextEditingController();

    final formKey = GlobalKey<FormState>();

    // Controllers
    final TextEditingController nameController = TextEditingController();
    final TextEditingController FatherNameController = TextEditingController();
    final TextEditingController nationalIDforMotherController = TextEditingController();
    final TextEditingController nationalIDforFatherController = TextEditingController();
    final TextEditingController nationalIDforProviderController = TextEditingController();
    final TextEditingController nationalIDforGuardianController = TextEditingController();
    final TextEditingController NameOfProviderController = TextEditingController();
    final TextEditingController FamilyBookNumberController = TextEditingController();
    final TextEditingController homePlaceController = TextEditingController();
    final TextEditingController landlinePhoneNumberController = TextEditingController();

    String? selectedMaritalStatus;
    String? selectedHealthStatuOfMother;
    String? selectedHealthStatuOfFather;
    String? selectedCauseOfDeathOfMother;
    String? selectedCauseOfDeathOfFather;

    String? selectedHealthStatuOfGuardian;
    String? selectedHealthStatuOfProvider;
    String? selectedCauseOfDeathOfGuardian;
    String? selectedCauseOfDeathOfProvider;

    String? selectedRelationshipOfProvider;
    String? selectedRelationshipOfGuardian;
    String? selectedNumberOfChildren;
    String? selectedNumberOfSector;
    String? selectedAreaName; // لحفظ اسم المنطقة المختارة

    String? selectedHousingStatus;
    String? selectedNatureHfHousing;

    final screenWidth = MediaQuery.of(context).size.width;
// دالة للتحقق من أن الرقم الوطني يتكون من 11 رقمًا
    String? validateNationalID(String? value) {
      if (value == null || value.isEmpty) {
        return 'يرجى إدخال الرقم الوطني';
      }
      if (value.length != 11) {
        return 'يجب أن يتكون الرقم الوطني من 11 رقمًا';
      }
      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
        return 'يجب أن يحتوي الرقم الوطني على أرقام فقط';
      }
      return null;
    }


    showDialog(
      context: context,
      builder: (context) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => SearchByNameOrNumberCubit()),
            BlocProvider(create: (context) => CreateFamilySponsorshipRequestCubit()),
          ],
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: StatefulBuilder(
              builder: (context, setStateDialog) {
                final List<Widget> steps = [
                  // Step 0 - اختيار العائلة
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        "يرجى اختيار الوصي لإكمال إضافة طلب الكفالة .",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 30),
                      TextFormField(
                        decoration: InputDecoration(
                          hintText: 'ابحث عن الوصي...',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onChanged: (value) {
                          searchQuery = value;
                          SearchByNameOrNumberCubit.get(context).searchByNameOrNumber(query: value);
                        },
                      ),
                      const SizedBox(height: 16),
                      BlocBuilder<SearchByNameOrNumberCubit, SearchByNameOrNumberState>(
                        builder: (context, state) {
                          if (state is SearchByNameOrNumberLoadingState) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          if (state is SearchByNameOrNumberErrorState) {
                            return Center(child: Text(state.error));
                          }
                          if (state is SearchByNameOrNumberSuccessState) {
                            final users = SearchByNameOrNumberCubit
                                .get(context)
                                .searchByNameOrNumberModel
                                .users ?? [];

                            if (users.isEmpty) {
                              return const Text("لا توجد نتائج");
                            }

                            return Column(
                              children: users.map((user) {
                                final isSelected = selectedFamilyId == user.id.toString();

                                return GestureDetector(
                                  onTap: () {
                                    setStateDialog(() {
                                      saveThing.user_Id = user.id;
                                      if (selectedFamilyId == user.id.toString()) {
                                        selectedFamilyId = null;
                                      } else {
                                        selectedFamilyId = user.id.toString();
                                      }
                                      showFamilySelectionError = false;
                                    });
                                  },
                                  child: Card(
                                    color: isSelected ? Colors.orange[100] : Colors.white,
                                    elevation: 3,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      side: BorderSide(
                                        color: isSelected ? ConstColors.orange : Colors.grey[300]!,
                                        width: 1,
                                      ),
                                    ),
                                    child: ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor: isSelected ? ConstColors.orange : Colors.grey[300],
                                        child: isSelected
                                            ? const Icon(Icons.check, color: Colors.white)
                                            : const Icon(Icons.person, color: Colors.white),
                                      ),
                                      title: Text(
                                        user.FirstName+' '+user.FatherName+' '+user.LastName,
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                      subtitle: Text("رقم الموبايل: ${user.PhoneNumber}"),
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                      if (showFamilySelectionError)
                        const Padding(
                          padding: EdgeInsets.only(top: 8),
                          child: Text(
                            "يرجى اختيار عائلة للمتابعة",
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                    ],
                  ),

                  // Step 1 - الأم
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        "يرجى إدخال معلومات الأم .",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 30),
                      // yesNoSelectorFormField(
                      //   label: ConstStrings.IsMotherGuardian + "؟",
                      //   selectedValue: selectedAnswerForMotherGuardian,
                      //   onChanged: (val) {
                      //     setStateDialog(() {
                      //       selectedAnswerForMotherGuardian = val;
                      //       showFatherGuardianQuestion = val != "نعم";
                      //       showGuardianStep = val != "نعم";
                      //       if (val == "نعم") {
                      //         showFatherName = true;
                      //         selectedAnswerForFatherGuardian = "";
                      //       }
                      //     });
                      //   },
                      //   validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                      // ),
                      yesNoSelectorFormField(
                        label: ConstStrings.IsMotherGuardian + "؟",
                        selectedValue: selectedAnswerForMotherGuardian,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedAnswerForMotherGuardian = val;
                            showFatherGuardianQuestion = val != "نعم";
                            showGuardianStep = val != "نعم";

                            // إذا تم اختيار أن الأم هي الوصي وتحقق من حالتها الصحية
                            if (val == "نعم" && selectedHealthStatuOfMother == "متوفية") {
                              selectedHealthStatuOfMother = null; // إعادة تعيين الحالة الصحية
                              motherCauseOfDeathController.text = ""; // مسح سبب الوفاة
                            }

                            if (val == "نعم") {
                              showFatherName = true;
                              selectedAnswerForFatherGuardian = "";
                            }
                          });
                        },
                        validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                      ),
                      if (showGuardianStep)
                        inputFormFieldWithIcon(
                          label: ConstStrings.MotherName,
                          controller: nameController,
                          icon: Icons.person,
                          hint: "أدخل اسم الأم",
                          validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
                        ),
                      infoDropdownFormField(
                        label: ConstStrings.MaritalStatus,
                        options: maritalStatusMap.keys.toList(),
                        selectedValue: selectedMaritalStatus,
                        onChanged: (val) => setStateDialog(() => selectedMaritalStatus = val),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار الحالة الاجتماعية';
                          return null;
                        },
                      ),
                      // infoDropdownFormField(
                      //   label: ConstStrings.healthStatuOfMother,
                      //   options: motherHealthStatusMap.keys.toList(),
                      //   selectedValue: selectedHealthStatuOfMother,
                      //   onChanged: (val) {
                      //     setStateDialog(() {
                      //       selectedHealthStatuOfMother = val;
                      //       if (val != "متوفية") {
                      //         motherCauseOfDeathController.text = "";
                      //       }
                      //     });
                      //   },
                      //   validator: (value) {
                      //     if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
                      //     return null;
                      //   },
                      // ),
                      infoDropdownFormField(
                        label: ConstStrings.healthStatuOfMother,
                        options: motherHealthStatusMap.keys.toList(),
                        selectedValue: selectedHealthStatuOfMother,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedHealthStatuOfMother = val;
                            if (val != "متوفية") {
                              motherCauseOfDeathController.text = "";
                            }
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';

                          // التحقق إذا كانت الأم هي الوصي أو المعيل ولا يمكن أن تكون متوفية
                          if ((selectedAnswerForMotherGuardian == "نعم" || selectedAnswerForMotherProvider == "نعم") &&
                              value == "متوفية") {
                            return "لا يمكن أن تكون الأم متوفية إذا كانت هي الوصي أو المعيل";
                          }

                          return null;
                        },
                      ),
                      if (selectedHealthStatuOfMother == "متوفية")
                        infoDropdownFormField(
                          label: "سبب الوفاة",
                          options: motherCauseOfDeathMap.keys.toList(),
                          selectedValue: selectedCauseOfDeathOfMother,
                          onChanged: (val) => setStateDialog(() => selectedCauseOfDeathOfMother = val),
                          validator: (val) {
                            if (selectedHealthStatuOfMother == "متوفية" && (val == null || val.isEmpty)) {
                              return "يرجى إدخال سبب الوفاة";
                            }
                            return null;
                          },
                        ),

                      inputFormFieldWithIcon(
                        label: ConstStrings.NationalIDforMother,
                        controller: nationalIDforMotherController,
                        icon: Icons.numbers,
                        hint: "أدخل الرقم الوطني",
                        validator: validateNationalID,
                      ),
                      // yesNoSelectorFormField(
                      //   label: ConstStrings.IsMotherProvider + "؟",
                      //   selectedValue: selectedAnswerForMotherProvider,
                      //   onChanged: (val) {
                      //     setStateDialog(() {
                      //       selectedAnswerForMotherProvider = val;
                      //       showFatherProviderQuestion = val != "نعم";
                      //       showProviderStep = val != "نعم";
                      //       if (val == "نعم") {
                      //         selectedAnswerForFatherProvider = "";
                      //       }
                      //     });
                      //   },
                      //   validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                      // ),
                      yesNoSelectorFormField(
                        label: ConstStrings.IsMotherProvider + "؟",
                        selectedValue: selectedAnswerForMotherProvider,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedAnswerForMotherProvider = val;
                            showFatherProviderQuestion = val != "نعم";
                            showProviderStep = val != "نعم";

                            // إذا تم اختيار أن الأم هي المعيل وتحقق من حالتها الصحية
                            if (val == "نعم" && selectedHealthStatuOfMother == "متوفية") {
                              selectedHealthStatuOfMother = null; // إعادة تعيين الحالة الصحية
                              motherCauseOfDeathController.text = ""; // مسح سبب الوفاة
                            }

                            if (val == "نعم") {
                              selectedAnswerForFatherProvider = "";
                            }
                          });
                        },
                        validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                      ),
                    ],
                  ),

                  // Step 2 - الأب
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        "يرجى إدخال معلومات الأب .",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 30),

                      if (showFatherGuardianQuestion)
                      // لاختيار الأب كوصي
                        yesNoSelectorFormField(
                          label: ConstStrings.IsFatherGuardian + "؟",
                          selectedValue: selectedAnswerForFatherGuardian,
                          onChanged: (val) {
                            setStateDialog(() {
                              selectedAnswerForFatherGuardian = val;
                              showFatherName = val != 'نعم';
                              showGuardianStep = val != 'نعم';

                              // إذا تم اختيار أن الأب هو الوصي وتحقق من حالته الصحية
                              if (val == "نعم" && selectedHealthStatuOfFather == "متوفي") {
                                selectedHealthStatuOfFather = null; // إعادة تعيين الحالة الصحية
                                fatherCauseOfDeathController.text = ""; // مسح سبب الوفاة
                              }
                            });
                          },
                          validator: (val) {
                            if (showFatherGuardianQuestion && (val == null || val.isEmpty)) {
                              return "يرجى اختيار نعم أو لا";
                            }
                            return null;
                          },
                        ),


                        // yesNoSelectorFormField(
                        //   label: ConstStrings.IsFatherGuardian + "؟",
                        //   selectedValue: selectedAnswerForFatherGuardian,
                        //   onChanged: (val) {
                        //     setStateDialog(() {
                        //       selectedAnswerForFatherGuardian = val;
                        //       showFatherName = val != 'نعم';
                        //       showGuardianStep = val != 'نعم';
                        //     });
                        //   },
                        //   validator: (val) {
                        //     if (showFatherGuardianQuestion && (val == null || val.isEmpty)) {
                        //       return "يرجى اختيار نعم أو لا";
                        //     }
                        //     return null;
                        //   },
                        // ),
                      if (showFatherName)
                        inputFormFieldWithIcon(
                          label: ConstStrings.EnterInformationOfFather,
                          controller: FatherNameController,
                          icon: Icons.person,
                          hint: "أدخل اسم الأب",
                          validator: (val) {
                            if (showFatherName && (val == null || val.isEmpty)) {
                              return "يرجى إدخال اسم الأب";
                            }
                            return null;
                          },
                        ),
                      // infoDropdownFormField(
                      //   label: ConstStrings.healthStatuOfFather,
                      //   options: fatherHealthStatusMap.keys.toList(),
                      //   selectedValue: selectedHealthStatuOfFather,
                      //   onChanged: (val) {
                      //     setStateDialog(() {
                      //       selectedHealthStatuOfFather = val;
                      //       if (val != "متوفي") {
                      //         fatherCauseOfDeathController.text = "";
                      //       }
                      //     });
                      //   },
                      //   validator: (value) {
                      //     if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
                      //     return null;
                      //   },
                      // ),
                      infoDropdownFormField(
                        label: ConstStrings.healthStatuOfFather,
                        options: fatherHealthStatusMap.keys.toList(),
                        selectedValue: selectedHealthStatuOfFather,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedHealthStatuOfFather = val;
                            if (val != "متوفي") {
                              fatherCauseOfDeathController.text = "";
                            }
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';

                          // التحقق إذا كان الأب هو الوصي أو المعيل ولا يمكن أن يكون متوفياً
                          if ((selectedAnswerForFatherGuardian == "نعم" || selectedAnswerForFatherProvider == "نعم") &&
                              value == "متوفي") {
                            return "لا يمكن أن يكون الأب متوفياً إذا كان هو الوصي أو المعيل";
                          }

                          return null;
                        },
                      ),
                      if (selectedHealthStatuOfFather == "متوفي")
                        infoDropdownFormField(
                          label: "سبب الوفاة",
                          options: fatherCauseOfDeathMap.keys.toList(),
                          selectedValue: selectedCauseOfDeathOfFather,
                          onChanged: (val) => setStateDialog(() => selectedCauseOfDeathOfFather = val),
                          validator: (val) {
                            if (selectedHealthStatuOfMother == "متوفي" && (val == null || val.isEmpty)) {
                              return "يرجى إدخال سبب الوفاة";
                            }
                            return null;
                          },
                        ),

                      inputFormFieldWithIcon(
                        label: ConstStrings.NationalIDforFather,
                        controller: nationalIDforFatherController,
                        icon: Icons.numbers,
                        hint: "أدخل الرقم الوطني",
                        validator: validateNationalID,
                      ),
                      if (showFatherProviderQuestion )
                      // لاختيار الأب كمعيل
                        yesNoSelectorFormField(
                          label: ConstStrings.IsFatherProvider + "؟",
                          selectedValue: selectedAnswerForFatherProvider,
                          onChanged: (val) {
                            setStateDialog(() {
                              selectedAnswerForFatherProvider = val;
                              showProviderStep = val != "نعم";

                              // إذا تم اختيار أن الأب هو المعيل وتحقق من حالته الصحية
                              if (val == "نعم" && selectedHealthStatuOfFather == "متوفي") {
                                selectedHealthStatuOfFather = null; // إعادة تعيين الحالة الصحية
                                fatherCauseOfDeathController.text = ""; // مسح سبب الوفاة
                              }
                            });
                          },
                          validator: (val) {
                            if (showFatherProviderQuestion && (val == null || val.isEmpty)) {
                              return "يرجى اختيار نعم أو لا";
                            }
                            return null;
                          },
                        ),
                        // yesNoSelectorFormField(
                        //   label: ConstStrings.IsFatherProvider + "؟",
                        //   selectedValue: selectedAnswerForFatherProvider,
                        //   onChanged: (val) {
                        //     setStateDialog(() {
                        //       selectedAnswerForFatherProvider = val;
                        //       showProviderStep = val != "نعم";
                        //     });
                        //   },
                        //   validator: (val) {
                        //     if (showFatherProviderQuestion && (val == null || val.isEmpty)) {
                        //       return "يرجى اختيار نعم أو لا";
                        //     }
                        //     return null;
                        //   },
                        // ),
                    ],
                  ),

                  // Step 3 - الوصي (إذا لم تكن الأم أو الأب هما الوصي)
                  if (showGuardianStep &&
                      (selectedAnswerForMotherGuardian != "نعم" ||
                          selectedAnswerForFatherGuardian != "نعم"))
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        Text(
                          "يرجى إدخال معلومات الوصي .",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 30),

                        infoDropdownFormField(
                          label: ConstStrings.relationshipOfGuardian,
                          options: Relationship,
                          selectedValue: selectedRelationshipOfGuardian,
                          onChanged: (val) => setStateDialog(() => selectedRelationshipOfGuardian = val),
                          validator: (value) {
                            if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
                            return null;
                          },
                        ),
                        infoDropdownFormField(
                          label: 'الحالة الصحية للوصي',
                          options: GuardianHealthStatusMap.keys.toList(),
                          selectedValue: selectedHealthStatuOfGuardian,
                          onChanged: (val) {
                            setStateDialog(() {
                              selectedHealthStatuOfGuardian = val;

                            });
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
                            return null;
                          },
                        ),
                        inputFormFieldWithIcon(
                          label: " الرقم الوطني للوصي",
                          controller: nationalIDforGuardianController,
                          icon: Icons.numbers,
                          hint: "أدخل الرقم الوطني",
                          validator: validateNationalID,
                        ),
                        if (showFatherProviderQuestion)
                          yesNoSelectorFormField(
                            label: 'هل الوصي هو المعيل؟',
                            selectedValue: selectedAnswerForGuardianProvider,
                            onChanged: (val) {
                              setStateDialog(() {
                                selectedAnswerForGuardianProvider = val;
                                showProviderStep = val != "نعم";

                              });
                            },
                            validator: (val) {
                              if (showFatherProviderQuestion && (val == null || val.isEmpty)) {
                                return "يرجى اختيار نعم أو لا";
                              }
                              return null;
                            },
                            // validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                          ),
                      ],
                    ),

                  // Step 4 - المعيل (إذا لم يكن الأم أو الأب أو الوصي هم المعيل)
                  if (showProviderStep &&
                      (selectedAnswerForMotherProvider != "نعم" ||
                          selectedAnswerForFatherProvider != "نعم" ||
                          selectedAnswerForGuardianProvider != "نعم"))
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        yesNoSelectorFormField(
                          label: 'هل يوجد للعائلة معيل..؟',
                          selectedValue: selectedAnswerProvider,
                          onChanged: (val) {
                            setStateDialog(() {
                              selectedAnswerProvider = val;
                              showProvider = val != "لا";
                            });
                          },
                          validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                        ),
                        if (showProvider)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "يرجى إدخال معلومات المعيل .",
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                              const SizedBox(height: 30),
                              inputFormFieldWithIcon(
                                label: ConstStrings.EnterInformationOfProvider,
                                controller: NameOfProviderController,
                                icon: Icons.person,
                                hint: "أدخل اسم المعيل",
                                validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
                              ),
                              infoDropdownFormField(
                                label: ConstStrings.RelationshipOfProvider,
                                options: Relationship,
                                selectedValue: selectedRelationshipOfProvider,
                                onChanged: (val) => setStateDialog(() => selectedRelationshipOfProvider = val),
                                validator: (value) {
                                  if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
                                  return null;
                                },
                              ),
                              infoDropdownFormField(
                                label: 'الحالة الصحية للمعيل',
                                options: ProviderHealthStatusMap.keys.toList(),
                                selectedValue: selectedHealthStatuOfProvider,
                                onChanged: (val) {
                                  setStateDialog(() {
                                    selectedHealthStatuOfProvider = val;

                                  });
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
                                  return null;
                                },
                              ),
                              inputFormFieldWithIcon(
                                label: " الرقم الوطني للمعيل",
                                controller: nationalIDforProviderController,
                                icon: Icons.numbers,
                                hint: "أدخل الرقم الوطني",
                                validator: validateNationalID,
                              ),
                            ],
                          ),
                      ],
                    ),

                  // Step 5 - معلومات العائلة
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        "يرجى إدخال معلومات العائلة .",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 30),
                      infoDropdownFormField(
                        label: 'عدد الأطفال',
                        options: ["1", "2", "3", "4", "5", "6", "7", "8"],
                        selectedValue: selectedNumberOfChildren,
                        onChanged: (val) => setStateDialog(() => selectedNumberOfChildren = val),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار عدد الأطفال';
                          return null;
                        },
                      ),
                      inputFormFieldWithIcon(
                        label: 'رقم دفتر العائلة',
                        controller: FamilyBookNumberController,
                        icon: Icons.numbers,
                        hint: 'رقم دفتر العائلة',
                          validator: (val) => val == null || val.isEmpty ? "يرجى إدخال رقم دفتر العائلة" : null,

                      //     validator: (val) {
                      //     if (val == null || val.isEmpty) return "يرجى إدخال رقم دفتر العائلة";
                      //     if (val.length >4) return "رقم دفتر العائلة يجب أن يكون 4 أرقام على الأكثر";
                      //     return null;
                      // }
                      ),
                      inputFormFieldWithIcon(
                        label: ConstStrings.HousingInformation,
                        controller: homePlaceController,
                        icon: Icons.location_on,
                        hint: ConstStrings.PlaceOfResidence,
                        validator: (val) => val == null || val.isEmpty ? "يرجى إدخال العنوان" : null,
                      ),
                      // infoDropdownFormField(
                      //   label: 'القطاع',
                      //   options: ["1", "2", "3", "4", "5", "6", "7", "8","9","10",
                      //     "11", "12", "13", "14", "15", "16", "17", "18","19","20","21", "22", "23", "24", "25",
                      //     "26", "27", "28","29","30","31", "32", "33", "34", "35", "36", "37"],
                      //   selectedValue: selectedNumberOfSector,
                      //   onChanged: (val) => setStateDialog(() => selectedNumberOfSector = val),
                      //   validator: (value) {
                      //     if (value == null || value.isEmpty) return 'يرجى اختيار رقم القطاع';
                      //     return null;
                      //   },
                      // ),
                      infoDropdownFormField(
                        label: 'القطاع',
                        options: sectors, // استخدام قائمة المناطق بدلاً من الأرقام
                        selectedValue: selectedAreaName,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedAreaName = val;
                            // يمكنك هنا الحصول على الرقم المقابل للمنطقة إذا لزم الأمر
                            // int areaIndex = sectors.indexOf(val!) + 1; // +1 لأن الفهرس يبدأ من 0
                            selectedNumberOfSector =(sectors.indexOf(val!) + 1).toString();
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار المنطقة';
                          return null;
                        },
                      ),
                      infoDropdownFormField(
                        label: ConstStrings.HousingStatus,
                        options: [ConstStrings.Good, ConstStrings.Middle, ConstStrings.Bad],
                        selectedValue: selectedHousingStatus,
                        onChanged: (val) => setStateDialog(() => selectedHousingStatus = val),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار حالة السكن';
                          return null;
                        },
                      ),
                      infoDropdownFormField(
                        label: ConstStrings.NatureHfHousing,
                        options: [ConstStrings.King, ConstStrings.Fare, ConstStrings.Hosting],
                        selectedValue: selectedNatureHfHousing,
                        onChanged: (val) => setStateDialog(() => selectedNatureHfHousing = val),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار طبيعة السكن';
                          return null;
                        },
                      ),
                      inputFormFieldWithIcon(
                        label: ConstStrings.ContactInformation,
                        controller: landlinePhoneNumberController,
                        icon: Icons.phone,
                        hint: ConstStrings.landlinePhoneNumber,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return null; // رقم الهاتف الأرضي اختياري

                          }
                          if (value.length != 10) {
                            return 'يجب أن يتكون رقم الهاتف من 10 أرقام';
                          }
                          if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                            return 'يجب أن يحتوي رقم الهاتف على أرقام فقط';
                          }
                          return null;
                        } ,
                      ),
                    ],
                  ),
                ];

                final isLastStep = currentStep == steps.length - 1;

                return BlocListener<CreateFamilySponsorshipRequestCubit, CreateFamilySponsorshipRequestState>(
                  listener: (context, state) {
                    if (state is CreateFamilySponsorshipRequestSuccessState) {
                      Navigator.pop(context);
                      showTopLeftSnackbar(context, state.createFamilySponsorshipRequestModel.message);
                      _filter();

                    } else if (state is CreateFamilySponsorshipRequestErrorState) {
                      showTopLeftSnackbar(context, isError: true, state.error);

                    }
                  },
                  child: Dialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    backgroundColor: ConstColors.gray,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      width: screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5,
                      height: screenWidth < 800 ? 500 : 600,
                      child: Form(
                        key: formKey,
                        child: Column(
                          children: [
                            Text(
                              'إضافة طلب كفالة عائلة',
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
                            ),
                            const SizedBox(height: 8),
                            const Divider(thickness: 2, color: ConstColors.darkBlue),
                            const SizedBox(height: 20),
                            Expanded(child: ListView(children: [steps[currentStep]])),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: ConstColors.orange,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                                  ),
                                  onPressed: currentStep == 0
                                      ? () => Navigator.pop(context)
                                      : () => setStateDialog(() => currentStep--),
                                  icon: Icon(currentStep == 0 ? Icons.close : Icons.arrow_back_ios, color: Colors.white),
                                  label: Text(currentStep == 0 ? "إلغاء" : "السابق", style: const TextStyle(color: Colors.white)),
                                ),
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: ConstColors.orange,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                                  ),
                                  onPressed: () {
                                    if (!formKey.currentState!.validate()) return;

                                    if (currentStep == 0 && selectedFamilyId == null) {
                                      setStateDialog(() => showFamilySelectionError = true);
                                      return;
                                    }

                                    if (isLastStep) {
                                      // التحقق النهائي من تناقض البيانات
                                      if ((selectedAnswerForMotherGuardian == "نعم" || selectedAnswerForMotherProvider == "نعم") &&
                                          selectedHealthStatuOfMother == "متوفية") {
                                        showTopLeftSnackbar(context, "خطأ: لا يمكن أن تكون الأم متوفية إذا كانت هي الوصي أو المعيل", isError: true);
                                        return;
                                      }

                                      if ((selectedAnswerForFatherGuardian == "نعم" || selectedAnswerForFatherProvider == "نعم") &&
                                          selectedHealthStatuOfFather == "متوفي") {
                                        showTopLeftSnackbar(context, "خطأ: لا يمكن أن يكون الأب متوفياً إذا كان هو الوصي أو المعيل", isError: true);
                                        return;
                                      }
                                      // بناء مصفوفة العائلة
                                      List<Map<String, dynamic>> familyMembers = [];

                                      // 1. إضافة الأم (إجبارية)
                                      familyMembers.add({
                                        "Relation": "الأم",
                                        "Name": selectedAnswerForMotherGuardian == "نعم" ? null :nameController.text,
                                        "NationalID": nationalIDforMotherController.text,
                                        "MaritalStatus": maritalStatusMap[selectedMaritalStatus] ?? selectedMaritalStatus,
                                        "HealthStatus": motherHealthStatusMap[selectedHealthStatuOfMother] ?? selectedHealthStatuOfMother,
                                        "Trustee": selectedAnswerForMotherGuardian == "نعم",
                                        "Sponsor": selectedAnswerForMotherProvider == "نعم",
                                        "CauseOfDeath": selectedHealthStatuOfMother == "متوفية" ? motherCauseOfDeathMap[selectedCauseOfDeathOfMother] : null

                                      });

                                      // 2. إضافة الأب (إجباري)
                                      familyMembers.add({
                                        "Relation": "الأب",
                                        "Name":selectedAnswerForFatherGuardian == "نعم"?null: FatherNameController.text,
                                        "NationalID": nationalIDforFatherController.text,
                                        "HealthStatus": fatherHealthStatusMap[selectedHealthStatuOfFather] ?? selectedHealthStatuOfFather,
                                        "Trustee": selectedAnswerForFatherGuardian == "نعم",
                                        "Sponsor": selectedAnswerForFatherProvider == "نعم",
                                        "CauseOfDeath": selectedHealthStatuOfFather == "متوفي" ? fatherCauseOfDeathMap[selectedCauseOfDeathOfFather] : null,
                                        "MaritalStatus": null
                                      });

                                      // 3. إضافة الوصي الإضافي (إذا لم تكن الأم أو الأب هما الوصي)
                                      if (showGuardianStep &&
                                          selectedAnswerForMotherGuardian != "نعم" &&
                                          selectedAnswerForFatherGuardian != "نعم") {
                                        familyMembers.add({
                                          "Relation": selectedRelationshipOfGuardian ?? "العم",
                                          "Name": null,
                                          "NationalID": nationalIDforGuardianController.text,
                                          "Trustee": true,
                                          "Sponsor": selectedAnswerForGuardianProvider == "نعم",
                                          "HealthStatus":GuardianHealthStatusMap[selectedHealthStatuOfGuardian] ?? selectedHealthStatuOfGuardian,
                                          "MaritalStatus": null,
                                          "CauseOfDeath": null
                                        });
                                      }

                                      // 4. إضافة المعيل الإضافي (إذا لم تكن الأم أو الأب أو الوصي هم المعيل)
                                      if (showProvider &&
                                          NameOfProviderController.text.isNotEmpty &&
                                          selectedAnswerForMotherProvider != "نعم" &&
                                          selectedAnswerForFatherProvider != "نعم" &&
                                          selectedAnswerForGuardianProvider != "نعم") {
                                        familyMembers.add({
                                          "Relation": selectedRelationshipOfProvider ?? "الخال",
                                          "Name": NameOfProviderController.text,
                                          "NationalID": nationalIDforProviderController.text,
                                          "Trustee": false,
                                          "Sponsor": true,
                                          "HealthStatus": ProviderHealthStatusMap[selectedHealthStatuOfProvider] ?? selectedHealthStatuOfProvider,
                                          "MaritalStatus": null,
                                          "CauseOfDeath": null
                                        });
                                      }
                                      // 2. التحقق من الأرقام الوطنية المكررة قبل الإرسال
                                      final nationalIDs = familyMembers
                                          .where((member) => member['NationalID'] != null) // تجاهل الأعضاء بدون رقم وطني
                                          .map((m) => m['NationalID'].toString())
                                          .toList();

                                      final duplicates = nationalIDs
                                          .where((id) => nationalIDs.where((i) => i == id).length > 1)
                                          .toSet();

                                      if (duplicates.isNotEmpty) {
                                        showDialog(
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            title: const Text("خطأ في البيانات"),
                                            content: Text("يوجد أرقام وطنية مكررة: ${duplicates.join(', ')}"),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(context),
                                                child: const Text("حسناً"),
                                              ),
                                            ],
                                          ),
                                        );
                                        return; // لا تتابع الإرسال
                                      }

                                      print("بيانات العائلة المرسلة: ${jsonEncode(familyMembers)}");

                                      // إرسال البيانات
                                      CreateFamilySponsorshipRequestCubit.get(context).createFamilySponsorshipRequest(

                                        userId: saveThing.user_Id,
                                        numberOfChildren: int.parse(selectedNumberOfChildren!),
                                        FamilyBookNumber: int.parse(FamilyBookNumberController.text),
                                        sectorId: int.parse(selectedNumberOfSector!),
                                        // sectorId: sectors.indexOf(selectedNumberOfSector!) + 1,
                                        landLineNumber: landlinePhoneNumberController.text.isEmpty
                                            ? null
                                            :landlinePhoneNumberController.text,
                                        address: homePlaceController.text,
                                        housingCondition: selectedHousingStatus ?? "جيد",
                                        housingType: selectedNatureHfHousing ?? "ملك",
                                        familyMembers: familyMembers,
                                      );
                                    } else {
                                      setStateDialog(() => currentStep++);
                                    }
                                  },
                                  icon: Icon(isLastStep ? Icons.check : Icons.arrow_forward_ios, color: Colors.white),
                                  label: Text(isLastStep ? "تأكيد" : "التالي", style: const TextStyle(color: Colors.white)),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    )..then((_){
      motherCauseOfDeathController.dispose();
      fatherCauseOfDeathController.dispose();
    });
  }

  // void shoActivateDetectionDialog(BuildContext context) {
  //   final List<String> classifications = ["مرفوض", "طلب كفالة"];
  //   final Map<String, int> rejectionReasons = {
  //     "الطفل لا يدري": 1,
  //     "العائلة غير محتاجة": 2,
  //     "سبب آخر": 3,
  //   };
  //
  //   List<String> selectedClassifications = [];
  //   List<int> selectedRejectionReasonIDs = [];
  //
  //
  //   final _formKey = GlobalKey<FormState>();
  //   final taskDescriptionController = TextEditingController();
  //   final deadlineController = TextEditingController();
  //
  //   return showCustomDialog(
  //     context: context,
  //     title: "رفع العائلات للكشف",
  //     contentBuilder: (setStateDialog) {
  //       return [
  //         BlocProvider(
  //           create: (context) => ActivateDetectionCubit(),
  //
  //           child: BlocConsumer<ActivateDetectionCubit, ActivateDetectionState>(
  //             listener: (context, state) {
  //               if (state is ActivateDetectionSuccessState) {
  //                 Navigator.of(context).pop();
  //                 showTopLeftSnackbar(context, ActivateDetectionCubit.get(context).activateInspectionModel!.message);
  //               }
  //               if (state is ActivateDetectionErrorState) {
  //                 showTopLeftSnackbar(context, state.error, isError: true);
  //               }
  //             },
  //             builder: (context, state) {
  //
  //               return Center(
  //                   child: SingleChildScrollView(
  //                     child: Form(
  //                       key: _formKey,
  //                       child: Column(
  //                         crossAxisAlignment: CrossAxisAlignment.start,
  //                         children: [
  //                           const SizedBox(height: 8),
  //                           Text(
  //                             "يرجى اختيار أصناف العائلات للكشف عنها وتاريخ الانتهاء من الكشف.",
  //                             style: TextStyle(color: Colors.grey[600]),
  //                           ),
  //                           const SizedBox(height: 20),
  //
  //                           // // حقل التصنيفات
  //                           // categorySelector(
  //                           //   context: context,
  //                           //   allCategories: classifications,
  //                           //   selectedCategories: selectedClassifications,
  //                           //   onCategoriesSelected: (selectedItems) {
  //                           //     setStateDialog(() {
  //                           //       selectedClassifications = selectedItems;
  //                           //       if (!selectedItems.contains("مرفوض")) {
  //                           //         selectedRejectionReasonIDs.clear();
  //                           //       }
  //                           //     });
  //                           //   },
  //                           // ),
  //                           //
  //                           // // حقل أسباب الرفض (يظهر فقط إذا تم اختيار "مرفوض")
  //                           // if (selectedClassifications.contains("مرفوض"))
  //                           //   reasonSelector(
  //                           //     context: context,
  //                           //     allReasons: rejectionReasons,
  //                           //     selectedReasonIds: selectedRejectionReasonIDs,
  //                           //     onReasonsSelected: (selectedIds) {
  //                           //       setStateDialog(() {
  //                           //         selectedRejectionReasonIDs = selectedIds;
  //                           //       });
  //                           //     },
  //                           //   ),
  //                           // حقل التصنيفات
  //                           MultiSelectDialog<String>(
  //                             context: context,
  //                             title: "اختر التصنيفات",
  //                             label: "التصنيفات",
  //                             items: {for (var item in classifications) item: item},
  //                             selectedValues: selectedClassifications,
  //                             onSelectionChanged: (values) {
  //                               setStateDialog(() {
  //                                 selectedClassifications = values.cast<String>();
  //                                 if (!values.contains("مرفوض")) {
  //                                   selectedRejectionReasonIDs.clear();
  //                                 }
  //                               });
  //                             },
  //                             prefixIcon: Icons.category,
  //                             chipColor: Colors.blue,
  //                           ),
  //
  //                           // حقل أسباب الرفض
  //                           if (selectedClassifications.contains("مرفوض"))
  //                             MultiSelectDialog<int>(
  //                               context: context,
  //                               title: "اختر أسباب الرفض",
  //                               label: "أسباب الرفض",
  //                               items: rejectionReasons,
  //                               selectedValues: selectedRejectionReasonIDs,
  //                               onSelectionChanged: (values) {
  //                                 setStateDialog(() {
  //                                   selectedRejectionReasonIDs = values.cast<int>();
  //                                 });
  //                               },
  //                               prefixIcon: Icons.report_problem,
  //                               chipColor: Colors.red,
  //                             ),
  //
  //
  //                           // حقل وصف المهمة
  //                           buildTextFormField(
  //                             prefixIcon: Icons.description,
  //                             controller: taskDescriptionController,
  //                             label: ConstStrings.TaskDescription,
  //                             keyboardType: TextInputType.text,
  //                           ),
  //                           const SizedBox(height: 12),
  //
  //                           // حقل التاريخ
  //                           GestureDetector(
  //                             onTap: () async {
  //                               final pickedDate = await showDatePicker(
  //                                 context: context,
  //                                 initialDate: DateTime.now(),
  //                                 firstDate: DateTime.now(),
  //                                 lastDate: DateTime(2100),
  //                               );
  //                               if (pickedDate != null) {
  //                                 final formatted = DateFormat('yyyy-MM-dd').format(pickedDate);
  //                                 deadlineController.text = formatted;
  //                               }
  //                             },
  //                             child: AbsorbPointer(
  //                               child: buildTextFormField(
  //                                 prefixIcon: Icons.access_time,
  //                                 controller: deadlineController,
  //                                 label: "تاريخ الانتهاء",
  //                               ),
  //                             ),
  //                           ),
  //                           const SizedBox(height: 20),
  //                         ],
  //                       ),
  //                     ),
  //                   ));
  //             },
  //           ),
  //         ),
  //       ];
  //     },
  //     primaryButtonText: ConstStrings.Confirmation,
  //     primaryButtonIcon: Icons.check,
  //     primaryButtonAction: () {
  //       if (_formKey.currentState!.validate()) {
  //         if (selectedClassifications.isEmpty) {
  //           showTopLeftSnackbar(context, "يرجى اختيار تصنيف واحد على الأقل", isError: true);
  //           return;
  //         }
  //
  //         if (selectedClassifications.contains("مرفوض") &&
  //             selectedRejectionReasonIDs.isEmpty) {
  //           showTopLeftSnackbar(context, "يرجى اختيار سبب الرفض", isError: true);
  //           return;
  //         }
  //
  //         final requestData = {
  //           "Classifications": selectedClassifications,
  //           "RejectionReasonIDs": selectedRejectionReasonIDs,
  //           "DueDate": deadlineController.text,
  //           "Description": taskDescriptionController.text,
  //         };
  //
  //         print("Request to API: $requestData");
  //         // هنا يمكنك إضافة كود إرسال البيانات للـ API
  //         ActivateDetectionCubit.get(context).activateDetection(
  //             classifications: selectedClassifications,
  //             rejectionReasonIDs: selectedRejectionReasonIDs,
  //             dueDate: deadlineController.text,
  //             description: taskDescriptionController.text);
  //       }
  //     },
  //     secondaryButtonText: ConstStrings.Ignore,
  //     secondaryButtonIcon: Icons.cancel,
  //     secondaryButtonAction: () {
  //       Navigator.of(context).pop();
  //     },
  //   );
  // }
  void shoActivateDetectionDialog(BuildContext context) {
    final cubit = ActivateDetectionCubit(); // إنشاء الكيوبت هنا

    final List<String> classifications =  [
      'أبناء الشهداء',
      'أبناء يتامى',
      'أبناء لأب مريض',
      'أبناء لأب فقير',
      'أبناء لأم مطلقة',
      'مرفوض',
      'متفرقات',
      'طلب كفالة'
    ];
    final Map<String, int> rejectionReasons = {
      'الحالة المادية للعائلة جيدة ولا تحتاج للكفالة': 1,
      'العائلة مرفوضة لأن جميع أطفالها مرفوضين': 2,
    };

    // نقل المتغيرات هنا لتكون متاحة لكل الأجزاء
    final _formKey = GlobalKey<FormState>();
    final taskDescriptionController = TextEditingController();
    final deadlineController = TextEditingController();
    List<String> selectedClassifications = [];
    List<int> selectedRejectionReasonIDs = [];

    return showCustomDialog(
      context: context,
      title: "رفع العائلات للكشف",
      contentBuilder: (setStateDialog) {
        return [
          BlocProvider.value(
            value: cubit,
            child: BlocConsumer<ActivateDetectionCubit, ActivateDetectionState>(
              listener: (context, state) {
                if (state is ActivateDetectionSuccessState) {
                  Navigator.of(context).pop();
                  showTopLeftSnackbar(context, ActivateDetectionCubit.get(context).activateInspectionModel!.message);
                  showCustomDialog(
                    context: context,
                    title:  ActivateDetectionCubit.get(context).activateInspectionModel!.message,
                    contentBuilder: (setStateDialog) {
                      return [
                        SingleChildScrollView(
                          child: Column(
                            children: [
                              if(ActivateDetectionCubit.get(context).activateInspectionModel!.stats.familiesTasks!=0)
                              buildInfoRow(Icons.family_restroom, 'عدد العائلات المرفوعة للكشف',  ActivateDetectionCubit.get(context).activateInspectionModel!.stats.familiesTasks.toString()),
                              const SizedBox(height: 20),
                              if(ActivateDetectionCubit.get(context).activateInspectionModel!.stats.sponsorshipRequestsTasks!=0)

                                buildInfoRow(Icons.family_restroom, 'عدد طلبات الكفالة المرفوعة للكشف',  ActivateDetectionCubit.get(context).activateInspectionModel!.stats.sponsorshipRequestsTasks.toString()),
                              const SizedBox(height: 20),
                              buildInfoRow(Icons.numbers, 'عدد مهام الكشف الكاملة',  ActivateDetectionCubit.get(context).activateInspectionModel!.stats.totalTasks.toString()),
                              const SizedBox(height: 20),
                              buildInfoRow(Icons.people, 'عدد الفرق التطوعية للكشف',  ActivateDetectionCubit.get(context).activateInspectionModel!.stats.teamsCount.toString()),
                              const SizedBox(height: 20),
                              buildInfoRow(Icons.task_outlined,'عدد مهام الكشف المنسوبة لكل فريق',  ActivateDetectionCubit.get(context).activateInspectionModel!.stats.avgTasksPerTeam.toString()),
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ];
                    },
                    primaryButtonText: "إغلاق",
                    primaryButtonIcon: Icons.cancel_outlined,
                    primaryButtonAction: () {
                      Navigator.of(context).pop();

                    },
                  );

                }
                if (state is ActivateDetectionErrorState) {
                  showTopLeftSnackbar(context, state.error, isError: true);
                }
              },
              builder: (context, state) {
                return Center(
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          Text(
                            "يرجى اختيار أصناف العائلات للكشف عنها وتاريخ الانتهاء من الكشف.",
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 20),

                          MultiSelectDialog<String>(
                            context: context,
                            title: "اختر التصنيفات",
                            label: "التصنيفات",
                            items: {for (var item in classifications) item: item},
                            selectedValues: selectedClassifications,
                            onSelectionChanged: (values) {
                              setStateDialog(() {
                                selectedClassifications = values.cast<String>();
                                if (!values.contains("مرفوض")) {
                                  selectedRejectionReasonIDs.clear();
                                }
                              });
                            },
                            prefixIcon: Icons.category,
                            chipColor: Colors.blue,
                          ),

                          // حقل أسباب الرفض
                          if (selectedClassifications.contains("مرفوض"))
                            MultiSelectDialog<int>(
                              context: context,
                              title: "اختر أسباب الرفض",
                              label: "أسباب الرفض",
                              items: rejectionReasons,
                              selectedValues: selectedRejectionReasonIDs,
                              onSelectionChanged: (values) {
                                setStateDialog(() {
                                  selectedRejectionReasonIDs = values.cast<int>();
                                });
                              },
                              prefixIcon: Icons.report_problem,
                              chipColor: Colors.red,
                            ),

                          inputFormFieldWithIcon(
                            label: ConstStrings.TaskDescription,
                            controller: taskDescriptionController,
                            icon: Icons.description,
                            hint: ConstStrings.TaskDescription,

                                validator: (val) {
                                if (val == null || val.isEmpty) return "يرجى إدخال وصف المهمة";
                                if (val.length <10) return "وصف المهمة يجب أن يحتوي 10 حروف على الأقل";
                                if (val.length >1000) return "وصف المهمة يجب أن يحتوي 1000 حروف على الأكثر";

                                return null;

                            }
                          ),
                          // // حقل وصف المهمة
                          // buildTextFormField(
                          //   prefixIcon: Icons.description,
                          //   controller: taskDescriptionController,
                          //   label: ConstStrings.TaskDescription,
                          //   keyboardType: TextInputType.text,
                          // ),
                          const SizedBox(height: 12),

                          // حقل التاريخ
                          GestureDetector(
                            onTap: () async {
                              final pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime.now(),
                                lastDate: DateTime(2100),
                              );
                              if (pickedDate != null) {
                                final formatted = DateFormat('yyyy-MM-dd').format(pickedDate);
                                deadlineController.text = formatted;
                              }
                            },
                            child: AbsorbPointer(
                              child: buildTextFormField(
                                prefixIcon: Icons.access_time,
                                controller: deadlineController,
                                label: "تاريخ الانتهاء",
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ];
      },
      primaryButtonText: ConstStrings.Confirmation,
      primaryButtonIcon: Icons.check,
      primaryButtonAction: () {
        if (_formKey.currentState!.validate()) {
          if (selectedClassifications.isEmpty) {
            showTopLeftSnackbar(context, "يرجى اختيار تصنيف واحد على الأقل", isError: true);
            return;
          }

          if (selectedClassifications.contains("مرفوض") &&
              selectedRejectionReasonIDs.isEmpty) {
            showTopLeftSnackbar(context, "يرجى اختيار سبب الرفض", isError: true);
            return;
          }


          cubit.activateDetection(
            classifications: selectedClassifications,
            rejectionReasonIDs: selectedRejectionReasonIDs,
            dueDate: deadlineController.text,
            description: taskDescriptionController.text,
          );
        }
      },
      secondaryButtonText: ConstStrings.Ignore,
      secondaryButtonIcon: Icons.cancel,
      secondaryButtonAction: () {

        cubit.close();
        Navigator.of(context).pop();
      },
    );
  }
}
