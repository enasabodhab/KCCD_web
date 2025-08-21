
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../bloc/AddShop cubit/AddShop_cubit.dart';
import '../../bloc/AddShop cubit/AddShop_state.dart';
import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';

class SponsorshipAdminClothingAndShoseInKindDonationsScreen extends StatelessWidget {
  final List<Map<String, String>> stores =  List.generate(
    50,
        (index) => {
      "name": "محل رقم ${index+1}",
      "type": "لباس",
      "gender": "ذكر/أنثى",
      "age": "كل الأعمار",
      "address": "الشارع العام",
    },
  );
  final List<Map<String, String>> Coupons =  List.generate(
    50,
        (index) => {
      "NumberOfCoupons":"20",
      "valueOfCoupon": "500",
      "TypeOfCoupon": "لباس",

    },
  );
  final List<Map<String, String>> bills =  List.generate(
    50,
        (index) => {


          "StoreName": "محل رقم ${index+1}",

          "NumberOfCoupons": "22",
      "valueOfCoupon": "500",
      "actualfinalvalue": "78",
      "amountpaid": "78",
      "Savings": "700",
    },
  );

  SponsorshipAdminClothingAndShoseInKindDonationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text(ConstStrings.TheClothingAndShoes),
            automaticallyImplyLeading: false,
            actions: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Center(
                  child: Text(
                    ConstStrings.TotalNumberOfCoupons+": 300",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 400,
                child: TabBar(
                  labelColor: ConstColors.darkBlue,

                  indicatorColor: ConstColors.darkBlue,

                  dividerColor: Colors.white,
                  tabs: const [
                    Tab(text:ConstStrings.PartnerStores),
                    Tab(text:ConstStrings.TheCoupons),
                    Tab(text: ConstStrings.TheBills),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    buildStoreTab(context),
                    buildCouponsTab(context),
                    buildBillsTab(context),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStoreTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              children: [
                // _buildTableHeader(),
                buildCustomTableHeader(
                  [
                    CustomTableCell(text: ConstStrings.StoreName ,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text:ConstStrings.TypeOfStore,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.Gender,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.age,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.Address,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: "", isIcon: true), // للحذف
                  ],
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 1062,
                  height: screenHeight *0.7,
                  child: ListView.builder(
                    itemCount: stores.length,
                    itemBuilder: (context, index) {
                      final store = stores[index];

                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: store['name'] ?? ""),
                          CustomTableCell(text: store['type'] ?? ""),
                          CustomTableCell(text: store['gender'] ?? ""),
                          CustomTableCell(text: store['age'] ?? ""),
                          CustomTableCell(text: store['address'] ?? ""),
                          CustomTableCell(
                            child: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                              },
                            ),
                            isIcon: true,
                          ),
                        ],
                      )
                      ;

                    },
                  ),
                ),

              ],
            ),
          ),
        ),
        BlocProvider(
          create: (context) => AddShopCubit(),
          child: BlocConsumer<AddShopCubit,AddShopState>(
            listener: (context, state) {
              if (state is AddShopSuccessState) {
                Navigator.of(context).pop();
                showTopLeftSnackbar(context, AddShopCubit.get(context).addShopModel!.message);
              }
              if (state is AddShopErrorState) {
                showTopLeftSnackbar(context, state.error, isError: true);
              }
            },
            builder: (context, state) {
              return  Positioned(
                bottom: 16,
                left: 16,
                child: customButton(
                  textColor:  Colors.white,
                  iconColor:  Colors.white,
                  color: ConstColors.orange,
                  onPressed: (){
                    final _formKey = GlobalKey<FormState>();
                    final StoreNameController = TextEditingController();
                    final AddresController = TextEditingController();
                    final PhoneNumberController = TextEditingController();
                    final LandLineNumberController = TextEditingController();
                    // String? selectedTypeStore;
                    // String? selectedTypeGender;
                    // String? selectedTypeAge;

                    final Map<String, int> stoeTypes = {
                      'لباس': 1,
                      'حذاء': 2,
                    };
                    List<int> selectedStoreTypesIDs = [];

                    var phoneMaskFormatter = MaskTextInputFormatter(
                        mask: '009639########',
                        filter: { "#": RegExp(r'[0-9]') },
                        type: MaskAutoCompletionType.lazy
                    );
                    var LandLineNumberMaskFormatter = MaskTextInputFormatter(
                        mask: '011#######',
                        filter: { "#": RegExp(r'[0-9]') },
                        type: MaskAutoCompletionType.lazy
                    );
                    showCustomDialog(
                      context: context,
                      title: "إضافة محل جديد",
                      contentBuilder: (setStateDialog) {
                        return [
                          SingleChildScrollView(
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 6),
                                  Text(
                                    "يرجى إدخال معلومات المحل الشريك:",
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                  const SizedBox(height: 40),


                                  inputFormFieldWithIcon(
                                      label: ConstStrings.StoreName,
                                      controller: StoreNameController,
                                      icon: Icons.store_mall_directory_outlined,
                                      hint: ConstStrings.StoreName,

                                      validator: (val) {
                                        if (val == null || val.isEmpty) return "يرجى إدخال اسم المحل";
                                        return null;

                                      }
                                  ),
                                  const SizedBox(height: 20),

                                  // buildDropdownField(
                                  //   label:ConstStrings.TypeOfStore ,
                                  //   items: ['لباس', 'حذاء'],
                                  //   prefixIcon: Icons.checkroom,
                                  //
                                  //   selectedValue: selectedTypeStore,
                                  //   onChanged: (value) {
                                  //     selectedTypeStore = value;
                                  //   },
                                  // ),
                                  MultiSelectDialog<int>(
                                    context: context,
                                    title: ConstStrings.TypeOfStore,
                                    label: ConstStrings.TypeOfStore,
                                    items: stoeTypes,
                                    selectedValues: selectedStoreTypesIDs,
                                    onSelectionChanged: (values) {
                                      setStateDialog(() {
                                        selectedStoreTypesIDs = values.cast<int>();
                                      });
                                    },
                                    prefixIcon: Icons.checkroom,
                                    chipColor: Colors.blue,
                                  ),

                                  // buildDropdownField(
                                  //   label:ConstStrings.Gender ,
                                  //   items: ['ذكر', 'أنثى'],
                                  //   prefixIcon: Icons.perm_identity,
                                  //
                                  //   selectedValue: selectedTypeGender,
                                  //   onChanged: (value) {
                                  //     selectedTypeGender = value;
                                  //   },
                                  // ),
                                  // const SizedBox(height: 20),
                                  //
                                  // buildDropdownField(
                                  //   label:ConstStrings.age ,
                                  //   items: ['6-13', '14-20','20 و ما فوق','كل الأعمار'],
                                  //   prefixIcon: Icons.date_range,
                                  //
                                  //   selectedValue: selectedTypeAge,
                                  //   onChanged: (value) {
                                  //     selectedTypeAge = value;
                                  //   },
                                  // ),
                                  const SizedBox(height: 20),

                                  inputFormFieldWithIcon(
                                      label: ConstStrings.Address,
                                      controller: AddresController,
                                      icon: Icons.location_on,
                                      hint: ConstStrings.Address,

                                      validator: (val) {
                                        if (val == null || val.isEmpty) return "يرجى إدخال العنوان";
                                        return null;

                                      }
                                  ),
                                  const SizedBox(height: 20),

                                  // inputFormFieldWithIcon(
                                  //     label:  'رقم الموبايل',
                                  //     controller: PhoneNumberController,
                                  //     icon: Icons.phone,
                                  //     hint:  'رقم الموبايل',
                                  //
                                  //     validator: (val) {
                                  //       if (val == null || val.isEmpty) return "يرجى إدخال رقم الموبايل";
                                  //       if (val.length != 14) return " رقم الموبايل يجب أن يحتوي 14 رقم";
                                  //       return null;
                                  //     }
                                  // ),
                                  inputFormFieldWithIcon(
                                      label: '009639XXXXXXXXX',
                                      controller: PhoneNumberController,
                                      icon: Icons.phone,
                                      hint: 'رقم الموبايل',
                                      inputFormatters: [phoneMaskFormatter], // إضافة قناع الإدخال هنا
                                      keyboardType: TextInputType.phone,
                                      validator: (val) {
                                        if (val == null || val.isEmpty) return "يرجى إدخال رقم الموبايل";
                                        if (val.length != 14) return "رقم الموبايل يجب أن يحتوي 14 رقم";
                                        if (!val.startsWith('009639')) return "يجب أن يبدأ الرقم بـ 009639";
                                        return null;
                                      }
                                  ),
                                  const SizedBox(height: 20),

                                  inputFormFieldWithIcon(
                                      label: "رقم الهاتف الأرضي إن وجد",
                                      controller: LandLineNumberController,
                                      icon: Icons.phone,
                                      inputFormatters: [LandLineNumberMaskFormatter], // إضافة قناع الإدخال هنا

                                      hint: "رقم الهاتف الأرضي إن وجد",

                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return null; // رقم الهاتف الأرضي اختياري

                                        }
                                        if (value.length != 10) {
                                          return 'يجب أن يتكون رقم الهاتف من 10 أرقام';
                                        }
                                        if (!value.startsWith('011')) return "يجب أن يبدأ الرقم بـ 011";

                                        if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                                          return 'يجب أن يحتوي رقم الهاتف على أرقام فقط';
                                        }
                                        return null;
                                      }
                                  ),





                                  const SizedBox(height: 30),
                                ],
                              ),
                            ),
                          ),
                        ];
                      },

                      primaryButtonText: "حفظ",
                      primaryButtonIcon: Icons.save,
                      primaryButtonAction: () {
                        if (_formKey.currentState!.validate()) {
                          AddShopCubit.get(context).addShop(
                              Types: selectedStoreTypesIDs,
                              ShopName: StoreNameController.text,
                              Address: AddresController.text,
                              PhoneNumber: PhoneNumberController.text,
                              LandLineNumber: LandLineNumberController.text);

                        }
                      },

                      secondaryButtonText: "تجاهل",
                      secondaryButtonIcon: Icons.cancel,
                      secondaryButtonAction: () {
                        Navigator.of(context).pop(); // إغلاق النافذة فقط
                      },
                    );

                  },
                  text:ConstStrings.Add_Store ,
                  icon: Icons.add,
                ),

              );
            },
          ),
        ),
      ],
    );
  }
  Widget buildCouponsTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              children: [
                buildCustomTableHeader(
                  [
                    CustomTableCell(text: ConstStrings.NumberOfCoupons ,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text:ConstStrings.valueOfCoupon,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.TypeOfCoupon,
                      textColor: ConstColors.darkBlue,),
                   ],
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 602,
                  height: screenHeight *0.7,
                  child: ListView.builder(
                    itemCount: Coupons.length,
                    itemBuilder: (context, index) {
                      final Coupon  = Coupons[index];

                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: Coupon ['NumberOfCoupons'] ?? ""),
                          CustomTableCell(text: Coupon ['valueOfCoupon'] ?? ""),
                          CustomTableCell(text: Coupon ['TypeOfCoupon'] ?? ""),

                        ],
                      )
                      ;

                    },
                  ),
                ),

              ],
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          child: customButton(
            textColor:  Colors.white,
            iconColor:  Colors.white,
            color: ConstColors.orange,
            onPressed: (){
              final _formKey = GlobalKey<FormState>();
              final StoreNameController = TextEditingController();
              final AddresController = TextEditingController();
              String? selectedTypeStore;
              String? selectedTypeGender;
              String? selectedTypeAge;




              showCustomDialog(
                context: context,
                title: ConstStrings.CreateCoupon,
                contentBuilder: (setStateDialog) {
                  return [
                    SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 6),
                            Text(
                              "يرجى إدخال معلومات الكوبون:",
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            const SizedBox(height: 40),

                            buildTextFormField(
                              prefixIcon: Icons.attach_money,
                              controller: StoreNameController,
                              label:ConstStrings.valueOfCoupon,
                              keyboardType: TextInputType.text,

                            ),
                            const SizedBox(height: 20),

                            buildDropdownField(
                              label:ConstStrings.TypeOfCoupon ,
                              items: [ConstStrings.Summer_outfit, ConstStrings.WinterClothes,ConstStrings.SummerShoes,ConstStrings.WinterShoes],
                              prefixIcon: Icons.checkroom,

                              selectedValue: selectedTypeStore,
                              onChanged: (value) {
                                selectedTypeStore = value;
                              },
                            ),



                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                  ];
                },

                primaryButtonText: "حفظ",
                primaryButtonIcon: Icons.save,
                primaryButtonAction: () {
                  if (_formKey.currentState!.validate()) {

                  }
                },

                secondaryButtonText: "تجاهل",
                secondaryButtonIcon: Icons.cancel,
                secondaryButtonAction: () {
                  Navigator.of(context).pop(); // إغلاق النافذة فقط
                },
              );

            },
            text:ConstStrings.CreateCoupon ,
            icon: Icons.add,
          ),

        ),
      ],
    );
  }
  Widget buildBillsTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              children: [
                buildCustomTableHeader(
                  [
                    CustomTableCell(text: ConstStrings.StoreName,
                    textColor: ConstColors.darkBlue,),
                    CustomTableCell(text:ConstStrings.NumberOfCoupons,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.valueOfCoupon,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.actualFinalValue,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.AmountPaid,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.Savings,
                      textColor: ConstColors.darkBlue,),

                  ],
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 1202,
                  height: screenHeight *0.7,
                  child: ListView.builder(
                    itemCount: bills.length,
                    itemBuilder: (context, index) {
                      final bill = bills[index];

                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: bill['StoreName'] ?? ""),
                          CustomTableCell(text:  bill['NumberOfCoupons'] ?? ""),
                          CustomTableCell(text: bill['valueOfCoupon'] ?? ""),
                          CustomTableCell(text: bill['actualfinalvalue'] ?? ""),
                          CustomTableCell(text: bill['amountpaid'] ?? ""),
                          CustomTableCell(text: bill['Savings'] ?? ""),

                        ],
                      )
                      ;

                    },
                  ),
                ),

              ],
            ),
          ),
        ),

      ],
    );
  }


}
