
import 'package:flutter/material.dart';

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

                            buildTextFormField(
                              prefixIcon: Icons.store_mall_directory_outlined,
                              controller: StoreNameController,
                              label:ConstStrings.StoreName,
                              keyboardType: TextInputType.text,

                            ),
                            const SizedBox(height: 20),

                            buildDropdownField(
                              label:ConstStrings.TypeOfStore ,
                              items: ['لباس', 'حذاء'],
                              prefixIcon: Icons.checkroom,

                              selectedValue: selectedTypeStore,
                              onChanged: (value) {
                                selectedTypeStore = value;
                              },
                            ),
                            const SizedBox(height: 20),

                            buildDropdownField(
                              label:ConstStrings.Gender ,
                              items: ['ذكر', 'أنثى'],
                              prefixIcon: Icons.perm_identity,

                              selectedValue: selectedTypeGender,
                              onChanged: (value) {
                                selectedTypeGender = value;
                              },
                            ),
                            const SizedBox(height: 20),

                            buildDropdownField(
                              label:ConstStrings.age ,
                              items: ['6-13', '14-20','20 و ما فوق','كل الأعمار'],
                              prefixIcon: Icons.date_range,

                              selectedValue: selectedTypeAge,
                              onChanged: (value) {
                                selectedTypeAge = value;
                              },
                            ),
                            const SizedBox(height: 20),
                            buildTextFormField(
                              prefixIcon: Icons.location_on,

                              controller: AddresController,
                              label: ConstStrings.Address,
                              keyboardType: TextInputType.text,
                            ),


                        // buildTextFormField(
                            //   prefixIcon: Icons.people_outline,
                            //
                            //   controller: TaskDescriptionController,
                            //   label: "اختر المتطوعين  ",
                            //   keyboardType: TextInputType.text,
                            // ),
                            // GestureDetector(
                            //   onTap: () {
                            //     showVolunteerSelectionDialog(
                            //       context: context,
                            //       allVolunteers: [ "ليلى", "محمد", "سارة", "خالد", "ليلى", "محمد", "سارة", "خالد","أحمد", "ليلى", "محمد", "سارة", "خالد"], // استبدلها لاحقًا بالبيانات من API
                            //       onSelected: (selected) {
                            //         setStateDialog(() {
                            //           volunteersController.text = "تم اختيار ${selected.length} متطوع${selected.length == 1 ? '' : 'ين'}";
                            //           // volunteersController.text = selected.join(", ");
                            //
                            //         });
                            //       },
                            //     );
                            //   },
                            //   child: AbsorbPointer(
                            //     child: buildTextFormField(
                            //       prefixIcon: Icons.people_outline,
                            //       controller: volunteersController,
                            //       label: "اختر المتطوعين",
                            //     ),
                            //   ),
                            // ),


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
            text:ConstStrings.Add_Store ,
            icon: Icons.add,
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
