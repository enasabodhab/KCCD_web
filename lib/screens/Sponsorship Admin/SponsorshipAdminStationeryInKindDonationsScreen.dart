
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/Save_thing.dart';
import 'package:kccd_web/bloc/getStationeryItems%20cubit/getStationeryItems_cubit.dart';
import 'package:kccd_web/bloc/getStationeryItems%20cubit/getStationeryItems_state.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../bloc/addItem cubit/addItem_cubit.dart';
import '../../bloc/addItem cubit/addItem_state.dart';
import '../../bloc/updateItemQuantity cubit/updateItemQuantity_cubit.dart';
import '../../bloc/updateItemQuantity cubit/updateItemQuantity_state.dart';
import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';

class SponsorshipAdminStationeryInKindDonationsScreen extends StatelessWidget {
  final List<Map<String, String>> elements =  List.generate(
    50,
        (index) => {
      "type": "حقيبة كبيرة",
      "number": "9",
      "actualPriceOfPiece": "87",
      "finalPrice": "87",
    },
  );
  final List<Map<String, String>> bags =  List.generate(
    50,
        (index) => {
      "class":"الاول",
      "NumberOfBags": "50",
      "price": "5000 ل.س",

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

  SponsorshipAdminStationeryInKindDonationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text(ConstStrings.TheStationery),
            automaticallyImplyLeading: false,
            actions: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Center(
                  child: Text(
                    ConstStrings.TotalNumberOfBags+": 300",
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
                width: 300,
                child: TabBar(
                  labelColor: ConstColors.darkBlue,

                  indicatorColor: ConstColors.darkBlue,

                  dividerColor: Colors.white,
                  tabs: const [
                    Tab(text:ConstStrings.TheElements),
                    Tab(text:ConstStrings.bags),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    buildElementsTab(context),
                    buildBagsTab(context),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildElementsTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        BlocBuilder<getStationeryItemsCubit,getStationeryItemsState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  children: [
                    // _buildTableHeader(),
                    buildCustomTableHeader(
                      [
                        CustomTableCell(text: ConstStrings.type ,
                          textColor: ConstColors.darkBlue,),
                        CustomTableCell(text:ConstStrings.currentQuantity,
                          textColor: ConstColors.darkBlue,),
                        CustomTableCell(text: ConstStrings.minimumQuantity,
                          textColor: ConstColors.darkBlue,

                        ),
                        CustomTableCell(text: ConstStrings.unitPrice,
                          textColor: ConstColors.darkBlue,),
                        CustomTableCell(text: ConstStrings.description,
                          textColor: ConstColors.darkBlue,

                        ),
                        CustomTableCell(text: ConstStrings.status,
                          textColor: ConstColors.darkBlue,),

                        // CustomTableCell(text: "", isIcon: true),

                      ],
                    ),
                    const SizedBox(height: 4),
                    ConditionalBuilder(
                      condition: state is getStationeryItemsSuccessState,
                      builder: (context) {
                        final cubit = getStationeryItemsCubit.get(context);
                        final list = cubit.GetStationeryItemsModel?.items;

                        if (list!.isEmpty) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,

                            children: [
                              SizedBox(height: 200,),
                              Center(child: Text(" لا توجد عناصر ")),
                            ],
                          );
                        }

                        return  SizedBox(
                          width: 1202,
                          height: screenHeight *0.7,
                          child: ListView.builder(
                            itemCount: list.length,
                            itemBuilder: (context, index) {
                              final element = list[index];

                              return buildCustomTableRow(
                                cells: [
                                  CustomTableCell(text: element.name),

                                  CustomTableCell(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [

                                            // Column(
                                            //   children: [
                                            //     Tooltip(
                                            //       message: 'زيادة عدد عناصر النوع',
                                            //
                                            //       child: GestureDetector(
                                            //         onTap: () {
                                            //           // ✅ زيادة العدد
                                            //         },
                                            //         child: Container(
                                            //           decoration: BoxDecoration(
                                            //             shape: BoxShape.circle,
                                            //             color: Colors.green.shade100,
                                            //           ),
                                            //           padding: const EdgeInsets.all(4),
                                            //           child: const Icon(Icons.add, size: 16, color: Colors.green),
                                            //         ),
                                            //       ),
                                            //     ),
                                            //     const SizedBox(height: 4),
                                            //     Tooltip(
                                            //       message: 'نقصان عدد عناصر النوع',
                                            //
                                            //       child: GestureDetector(
                                            //         onTap: () {
                                            //           // ✅ تنقيص العدد
                                            //         },
                                            //         child: Container(
                                            //           decoration: BoxDecoration(
                                            //             shape: BoxShape.circle,
                                            //             color: Colors.red.shade100,
                                            //           ),
                                            //           padding: const EdgeInsets.all(4),
                                            //           child: const Icon(Icons.remove, size: 16, color: Colors.red),
                                            //         ),
                                            //       ),
                                            //     ),
                                            //   ],
                                            // ),
                                            BlocProvider(


                                              create: (context) => updateItemQuantityCubit(),
                                              child: BlocConsumer<updateItemQuantityCubit,updateItemQuantityState>(
                                                listener: (context, state) {
                                                  if (state is updateItemQuantitySuccessState) {
                                                    Navigator.of(context).pop();
                                                    getStationeryItemsCubit.get(context).GetStationeryItems();
                                                    showTopLeftSnackbar(context, updateItemQuantityCubit.get(context).UpdateItemQuantityModel!.message);
                                                  }
                                                  if (state is updateItemQuantityErrorState) {
                                                    showTopLeftSnackbar(context, state.error, isError: true);
                                                  }
                                                },
                              builder: (context, state){
                                                  return Tooltip(
                                                    message: 'تعديل كمية العنصر',

                                                    child: GestureDetector(
                                                      onTap: (){
                                                        saveThing.Item_Id=element.id;
                                                        final _formKey = GlobalKey<FormState>();
                                                        // final type = TextEditingController();
                                                        final number = TextEditingController();
                                                        final price = TextEditingController();
                                                        final description = TextEditingController();
                                                        // final minimum_quantity = TextEditingController();

                                                        // متغيرات جديدة للتبرع
                                                        bool isDonation = false;
                                                        final donorName = TextEditingController();
                                                        final donorPhone = TextEditingController();
                                                        var phoneMaskFormatter = MaskTextInputFormatter(
                                                            mask: '009639########',
                                                            filter: { "#": RegExp(r'[0-9]') },
                                                            type: MaskAutoCompletionType.lazy
                                                        );
                                                        showCustomDialog(
                                                          context: context,
                                                          title: 'تعديل الكمية',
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
                                                                        "يرجى إدخال المعلومات الجديدة:",
                                                                        style: TextStyle(color: Colors.grey[600]),
                                                                      ),
                                                                      const SizedBox(height: 40),

                                                                      buildTextFormField(
                                                                        prefixIcon: Icons.numbers,
                                                                        controller: number,
                                                                        label: 'الكمية التي تريد ادخالها',
                                                                        keyboardType: TextInputType.number,
                                                                      ),
                                                                      const SizedBox(height: 20),


                                                                      buildTextFormField(
                                                                        prefixIcon: Icons.attach_money,
                                                                        controller: price,
                                                                        label: ConstStrings.unitPrice,
                                                                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                                                                      ),

                                                                      // سؤال التبرع
                                                                      const SizedBox(height: 30),
                                                                      Text(
                                                                        "هل هذه المواد تبرع عيني للجمعية؟",
                                                                        style: TextStyle(
                                                                          fontSize: 16,
                                                                          fontWeight: FontWeight.bold,
                                                                          color: Colors.grey[700],
                                                                        ),
                                                                      ),
                                                                      const SizedBox(height: 10),
                                                                      Row(
                                                                        children: [
                                                                          Expanded(
                                                                            child: RadioListTile<bool>(
                                                                              title: Text("نعم"),
                                                                              value: true,
                                                                              groupValue: isDonation,
                                                                              onChanged: (value) {
                                                                                setStateDialog(() {
                                                                                  isDonation = value!;
                                                                                });
                                                                              },
                                                                            ),
                                                                          ),
                                                                          Expanded(
                                                                            child: RadioListTile<bool>(
                                                                              title: Text("لا"),
                                                                              value: false,
                                                                              groupValue: isDonation,
                                                                              onChanged: (value) {
                                                                                setStateDialog(() {
                                                                                  isDonation = value!;
                                                                                });
                                                                              },
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),

                                                                      // حقول معلومات المتبرع (تظهر فقط إذا كان تبرعاً)
                                                                      if (isDonation) ...[
                                                                        const SizedBox(height: 20),
                                                                        Text(
                                                                          "معلومات المتبرع:",
                                                                          style: TextStyle(
                                                                            fontSize: 16,
                                                                            fontWeight: FontWeight.bold,
                                                                            color: Colors.grey[700],
                                                                          ),
                                                                        ),
                                                                        const SizedBox(height: 10),
                                                                        buildTextFormField(
                                                                          prefixIcon: Icons.person,
                                                                          controller: donorName,
                                                                          label: 'اسم المتبرع',
                                                                          keyboardType: TextInputType.text,
                                                                        ),
                                                                        const SizedBox(height: 15),
                                                                        buildTextFormField(
                                                                          prefixIcon: Icons.phone,
                                                                          controller: donorPhone,
                                                                          label: 'رقم هاتف المتبرع',
                                                                          keyboardType: TextInputType.phone,
                                                                        ),
                                                                        // inputFormFieldWithIcon(
                                                                        //     label: '009639XXXXXXXXX',
                                                                        //     controller: donorPhone,
                                                                        //     icon: Icons.phone,
                                                                        //     hint: ' رقم موبايل المتبرع',
                                                                        //     inputFormatters: [phoneMaskFormatter], // إضافة قناع الإدخال هنا
                                                                        //     keyboardType: TextInputType.phone,
                                                                        //     validator: (val) {
                                                                        //       if (val == null || val.isEmpty) return "يرجى إدخال رقم الموبايل";
                                                                        //       if (val.length != 14) return "رقم الموبايل يجب أن يحتوي 14 رقم";
                                                                        //       if (!val.startsWith('009639')) return "يجب أن يبدأ الرقم بـ 009639";
                                                                        //       return null;
                                                                        //     }
                                                                        // ),
                                                                      ],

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
                                                              updateItemQuantityCubit.get(context).UpdateItemQuantity(
                                                                quantity:int.parse(number.text) ,

                                                                unit_price: double.parse(price.text),
                                                                is_donation: isDonation,
                                                                donor_name: isDonation ? donorName.text : null,
                                                                donor_phone: isDonation ? donorPhone.text : null,
                                                              );
                                                            }
                                                          },
                                                          secondaryButtonText: "تجاهل",
                                                          secondaryButtonIcon: Icons.cancel,
                                                          secondaryButtonAction: () {
                                                            Navigator.of(context).pop();
                                                          },
                                                        );
                                                      },
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: Colors.green.shade100,
                                                        ),
                                                        padding: const EdgeInsets.all(4),
                                                        child: const Icon(Icons.edit, size: 16, color: Colors.blue),
                                                      ),
                                                    ),
                                                  );

                              }

                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              element.currentQuantity.toString(),
                                              style: const TextStyle(fontSize: 14, color: Colors.black),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),

                                  CustomTableCell(text: element.minimumQuantity.toString(),),
                                  CustomTableCell(text: element.unitPrice.toString()),
                                  CustomTableCell(text: element.description,),
                                  CustomTableCell(text: element.status),
                                  // BlocProvider(
                                  //   create: (context) => GetShopByIDCubit()..getShopByID(store.id), // تمرير store.id هنا
                                  //   child: BlocConsumer<GetShopByIDCubit, GetShopByIDState>(
                                  //     listener: (context, state) {
                                  //       // يمكنك إضافة Listener إذا needed
                                  //     },
                                  //     builder: (context, state) {
                                  //       final cubit = GetShopByIDCubit.get(context);
                                  //
                                  //       return CustomTableCell(
                                  //         child: Tooltip(
                                  //           message: 'عرض تفاصيل المحل',
                                  //           child: IconButton(
                                  //             icon: const Icon(Icons.info_outline, color: ConstColors.orange),
                                  //             onPressed: () {
                                  //               // saveThing.shopId = store.id;
                                  //
                                  //               showCustomDialog(
                                  //                 context: context,
                                  //                 title: "عرض تفاصيل المحل",
                                  //                 contentBuilder: (setStateDialog) {
                                  //                   // التحقق من حالة التحميل والبيانات
                                  //                   if (state is GetShopByIDLoadingState) {
                                  //                     return [
                                  //                       Center(child: CircularProgressIndicator(color: ConstColors.darkBlue))
                                  //                     ];
                                  //                   }
                                  //
                                  //                   if (state is GetShopByIDErrorState) {
                                  //                     return [
                                  //                       Center(child: Text("حدث خطأ: ${state.error}"))
                                  //                     ];
                                  //                   }
                                  //
                                  //                   if (state is GetShopByIDSuccessState && cubit.getShopByIDModel != null) {
                                  //                     return [
                                  //                       SingleChildScrollView(
                                  //                         child: Column(
                                  //                           children: [
                                  //                             buildInfoRow(Icons.store, ConstStrings.StoreName, cubit.getShopByIDModel!.shopName),
                                  //                             const SizedBox(height: 20),
                                  //                             buildInfoRow(Icons.checkroom, ConstStrings.TypeOfStore, cubit.getShopByIDModel!.types.map((type) => type.typeName).join('، ')),
                                  //                             const SizedBox(height: 20),
                                  //                             buildInfoRow(Icons.location_on, ConstStrings.Address, cubit.getShopByIDModel!.address),
                                  //                             const SizedBox(height: 20),
                                  //                             buildInfoRow(Icons.phone, 'رقم الموبايل', cubit.getShopByIDModel!.phoneNumber),
                                  //                             const SizedBox(height: 20),
                                  //                             buildInfoRow(Icons.phone, 'رقم الهاتف الأرضي', cubit.getShopByIDModel!.landLineNumber),
                                  //                             const SizedBox(height: 20),
                                  //                             buildInfoRow(Icons.info,"الحالة", cubit.getShopByIDModel!.status),
                                  //                             const SizedBox(height: 20),
                                  //                             // يمكنك إضافة المزيد من المعلومات هنا
                                  //                           ],
                                  //                         ),
                                  //                       ),
                                  //                     ];
                                  //                   }
                                  //
                                  //                   // حالة افتراضية إذا لم تكن هناك بيانات
                                  //                   return [
                                  //                     Center(child: Text("لا توجد بيانات للمتجر"))
                                  //                   ];
                                  //                 },
                                  //                 primaryButtonText: "إغلاق",
                                  //                 primaryButtonIcon: Icons.cancel_outlined,
                                  //                 primaryButtonAction: () {
                                  //                   Navigator.of(context).pop();
                                  //                 },
                                  //               );
                                  //             },
                                  //           ),
                                  //         ),
                                  //         isIcon: true,
                                  //       );
                                  //     },
                                  //   ),
                                  // ),


                                ],
                              )
                              ;

                            },
                          ),
                        );

                      },
                      fallback: (context) {
                        if (state is getStationeryItemsLoadingState) {
                          return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue));
                        } else if (state is getStationeryItemsErrorState) {
                          return Center(child: Text("حدث خطأ: ${state.error}"));
                        }
                        return const SizedBox();
                      },
                    ),


                  ],
                ),
              ),
            );
          },
        ),
        // Positioned(
        //   bottom: 16,
        //   left: 16,
        //   child: BlocProvider(
        //     create: (context) => addItemCubit(),
        //     child: BlocConsumer<addItemCubit,addItemState>(
        //       listener: (context, state) {
        //         if (state is addItemSuccessState) {
        //           Navigator.of(context).pop();
        //           getStationeryItemsCubit.get(context).GetStationeryItems();
        //           showTopLeftSnackbar(context, addItemCubit.get(context).AddItemModel!.message);
        //         }
        //         if (state is addItemErrorState) {
        //           showTopLeftSnackbar(context, state.error, isError: true);
        //         }
        //       },
        //       builder: (context, state) {
        //         return   customButton(
        //           textColor:  Colors.white,
        //           iconColor:  Colors.white,
        //           color: ConstColors.orange,
        //           onPressed: (){
        //             final _formKey = GlobalKey<FormState>();
        //             final type = TextEditingController();
        //             final number = TextEditingController();
        //             final price = TextEditingController();
        //             final description = TextEditingController();
        //             final minimum_quantity = TextEditingController();
        //
        //
        //
        //
        //             showCustomDialog(
        //               context: context,
        //               title: ConstStrings.AddNewItem,
        //               contentBuilder: (setStateDialog) {
        //                 return [
        //                   SingleChildScrollView(
        //                     child: Form(
        //                       key: _formKey,
        //                       child: Column(
        //                         crossAxisAlignment: CrossAxisAlignment.start,
        //                         children: [
        //                           const SizedBox(height: 6),
        //                           Text(
        //                             "يرجى إدخال معلومات العنصر:",
        //                             style: TextStyle(color: Colors.grey[600]),
        //                           ),
        //                           const SizedBox(height: 40),
        //
        //                           buildTextFormField(
        //                             prefixIcon: Icons.border_color_outlined,
        //                             controller: type,
        //                             label:'نوع العنصر',
        //                             keyboardType: TextInputType.text,
        //
        //                           ),
        //                           const SizedBox(height: 20),
        //                           buildTextFormField(
        //                             prefixIcon: Icons.border_color_outlined,
        //                             controller: description,
        //                             label:'الوصف',
        //                             keyboardType: TextInputType.text,
        //
        //                           ),
        //                           const SizedBox(height: 20),
        //                           buildTextFormField(
        //                             prefixIcon: Icons.numbers,
        //                             controller: number,
        //                             label:'الكمية التي تريد ادخالها',
        //                             keyboardType: TextInputType.text,
        //
        //                           ),
        //                           buildTextFormField(
        //                             prefixIcon: Icons.numbers,
        //                             controller: minimum_quantity,
        //                             label:'الحد الأدنى من كمية العنصر',
        //                             keyboardType: TextInputType.text,
        //
        //                           ),
        //                           const SizedBox(height: 20),
        //                           const SizedBox(height: 20), buildTextFormField(
        //                             prefixIcon: Icons.attach_money,
        //                             controller: price,
        //                             label:ConstStrings.unitPrice,
        //                             keyboardType: TextInputType.text,
        //
        //                           ),
        //
        //
        //
        //
        //                           const SizedBox(height: 30),
        //                         ],
        //                       ),
        //                     ),
        //                   ),
        //                 ];
        //               },
        //
        //               primaryButtonText: "حفظ",
        //               primaryButtonIcon: Icons.save,
        //               primaryButtonAction: () {
        //                 if (_formKey.currentState!.validate()) {
        //                   addItemCubit.get(context).AddItem(
        //                       name: type.text,
        //                       description: description.text,
        //                       unit_price:double.parse(price.text) ,
        //                       initial_quantity: int.parse(number.text),
        //                       minimum_quantity: int.parse(minimum_quantity.text)
        //
        //                   );
        //                 }
        //               },
        //
        //               secondaryButtonText: "تجاهل",
        //               secondaryButtonIcon: Icons.cancel,
        //               secondaryButtonAction: () {
        //                 Navigator.of(context).pop(); // إغلاق النافذة فقط
        //               },
        //             );
        //
        //           },
        //           text:ConstStrings.AddNewItem ,
        //           icon: Icons.add,
        //         );
        //       },
        //     ),
        //   ),
        //
        // ),
        Positioned(
          bottom: 16,
          left: 16,
          child: BlocProvider(
            create: (context) => addItemCubit(),
            child: BlocConsumer<addItemCubit, addItemState>(
              listener: (context, state) {
                if (state is addItemSuccessState) {
                  Navigator.of(context).pop();
                  getStationeryItemsCubit.get(context).GetStationeryItems();
                  showTopLeftSnackbar(context, addItemCubit.get(context).AddItemModel!.message);
                }
                if (state is addItemErrorState) {
                  showTopLeftSnackbar(context, state.error, isError: true);
                }
              },
              builder: (context, state) {
                return customButton(
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  color: ConstColors.orange,
                  onPressed: () {
                    final _formKey = GlobalKey<FormState>();
                    final type = TextEditingController();
                    final number = TextEditingController();
                    final price = TextEditingController();
                    final description = TextEditingController();
                    final minimum_quantity = TextEditingController();

                    // متغيرات جديدة للتبرع
                    bool isDonation = false;
                    final donorName = TextEditingController();
                    final donorPhone = TextEditingController();
                    var phoneMaskFormatter = MaskTextInputFormatter(
                        mask: '009639########',
                        filter: { "#": RegExp(r'[0-9]') },
                        type: MaskAutoCompletionType.lazy
                    );
                    showCustomDialog(
                      context: context,
                      title: ConstStrings.AddNewItem,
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
                                    "يرجى إدخال معلومات العنصر:",
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                  const SizedBox(height: 40),

                                  buildTextFormField(
                                    prefixIcon: Icons.border_color_outlined,
                                    controller: type,
                                    label: 'نوع العنصر',
                                    keyboardType: TextInputType.text,
                                  ),
                                  const SizedBox(height: 20),
                                  buildTextFormField(
                                    prefixIcon: Icons.border_color_outlined,
                                    controller: description,
                                    label: 'الوصف',
                                    keyboardType: TextInputType.text,
                                  ),
                                  const SizedBox(height: 20),
                                  buildTextFormField(
                                    prefixIcon: Icons.numbers,
                                    controller: number,
                                    label: 'الكمية التي تريد ادخالها',
                                    keyboardType: TextInputType.number,
                                  ),
                                  const SizedBox(height: 20),

                                  buildTextFormField(
                                    prefixIcon: Icons.numbers,
                                    controller: minimum_quantity,
                                    label: 'الحد الأدنى من كمية العنصر',
                                    keyboardType: TextInputType.number,
                                  ),
                                  const SizedBox(height: 20),
                                  buildTextFormField(
                                    prefixIcon: Icons.attach_money,
                                    controller: price,
                                    label: ConstStrings.unitPrice,
                                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                                  ),

                                  // سؤال التبرع
                                  const SizedBox(height: 30),
                                  Text(
                                    "هل هذه المواد تبرع عيني للجمعية؟",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: RadioListTile<bool>(
                                          title: Text("نعم"),
                                          value: true,
                                          groupValue: isDonation,
                                          onChanged: (value) {
                                            setStateDialog(() {
                                              isDonation = value!;
                                            });
                                          },
                                        ),
                                      ),
                                      Expanded(
                                        child: RadioListTile<bool>(
                                          title: Text("لا"),
                                          value: false,
                                          groupValue: isDonation,
                                          onChanged: (value) {
                                            setStateDialog(() {
                                              isDonation = value!;
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),

                                  // حقول معلومات المتبرع (تظهر فقط إذا كان تبرعاً)
                                  if (isDonation) ...[
                                    const SizedBox(height: 20),
                                    Text(
                                      "معلومات المتبرع:",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    buildTextFormField(
                                      prefixIcon: Icons.person,
                                      controller: donorName,
                                      label: 'اسم المتبرع',
                                      keyboardType: TextInputType.text,
                                    ),
                                    const SizedBox(height: 15),
                                    buildTextFormField(
                                      prefixIcon: Icons.phone,
                                      controller: donorPhone,
                                      label: 'رقم هاتف المتبرع',
                                      keyboardType: TextInputType.phone,
                                    ),
                                    // inputFormFieldWithIcon(
                                    //     label: '009639XXXXXXXXX',
                                    //     controller: donorPhone,
                                    //     icon: Icons.phone,
                                    //     hint: ' رقم موبايل المتبرع',
                                    //     inputFormatters: [phoneMaskFormatter], // إضافة قناع الإدخال هنا
                                    //     keyboardType: TextInputType.phone,
                                    //     validator: (val) {
                                    //       if (val == null || val.isEmpty) return "يرجى إدخال رقم الموبايل";
                                    //       if (val.length != 14) return "رقم الموبايل يجب أن يحتوي 14 رقم";
                                    //       if (!val.startsWith('009639')) return "يجب أن يبدأ الرقم بـ 009639";
                                    //       return null;
                                    //     }
                                    // ),
                                  ],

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
                          addItemCubit.get(context).AddItem(
                            name: type.text,
                            description: description.text,
                            unit_price: double.parse(price.text),
                            initial_quantity: int.parse(number.text),
                            minimum_quantity: int.parse(minimum_quantity.text),
                            is_donation: isDonation,
                            donor_name: isDonation ? donorName.text : null,
                            donor_phone: isDonation ? donorPhone.text : null,
                          );
                        }
                      },
                      secondaryButtonText: "تجاهل",
                      secondaryButtonIcon: Icons.cancel,
                      secondaryButtonAction: () {
                        Navigator.of(context).pop();
                      },
                    );
                  },
                  text: ConstStrings.AddNewItem,
                  icon: Icons.add,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
  Widget buildBagsTab(BuildContext context) {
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
                    CustomTableCell(text: ConstStrings.TheClass ,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text:ConstStrings.NumberBfBags,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.Price,
                      textColor: ConstColors.darkBlue,),
                  ],
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 602,
                  height: screenHeight *0.7,
                  child: ListView.builder(
                    itemCount: bags.length,
                    itemBuilder: (context, index) {
                      final bag  = bags[index];

                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: bag ['class'] ?? ""),
                          CustomTableCell(text: bag ['NumberOfBags'] ?? ""),
                          CustomTableCell(text: bag ['price'] ?? ""),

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
              // final type = TextEditingController();
              String? selectedClass;
              List<Map<String, dynamic>> items = [
                {'label': 'حقيبة كبيرة', 'count': 2},
                {'label': 'حقيبة صغيرة', 'count': 2},
                {'label': 'دفتر انجليزي', 'count': 2},
                {'label': 'دفتر عربي', 'count': 2},
                {'label': 'أقلام حبر', 'count': 2},
                {'label': 'قلم رصاص', 'count': 2},
                {'label': 'ممحاة', 'count': 2},
                {'label': 'مبراة', 'count': 2},


              ];

              showCustomDialog(
                context: context,
                title: 'تعبئة حقيبة',
                // primaryButtonText: 'تعبئة',
                // primaryButtonIcon: Icons.check,
                // primaryButtonAction: () {
                //   // قم بالحفظ أو الإجراء المطلوب
                //   Navigator.of(context).pop();
                // },
                contentBuilder: (setStateDialog) {
                  // return buildBagFillingDialogContent(setStateDialog);
                  return [
                    Form(
                      key: _formKey,
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        Text(
                          "يرجى اختيار الصف الدراسي وتحديد كمية العناصر المراد اضافتها للحقيبة .",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 30),

                        buildDropdownField(
                          label:ConstStrings.classroom ,
                          items: ['الصف الأول', 'الصف الثاني', 'الصف الثالث','الصف الرابع','الصف الخامس','الصف السادس','الصف السابع','الصف الثامن','الصف التاسع','الصف العاشر','الصف الحادي عشر','البكالوريا'],
                          prefixIcon: Icons.school,

                          selectedValue: selectedClass,
                          onChanged: (value) {
                            selectedClass = value;
                          },
                        ),

                        const SizedBox(height: 24),


                        Center(
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            runSpacing: 20,
                            spacing: 20,
                            children: items.map((item) {
                              return Container(
                                width: 110,
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: ConstColors.darkBlue, width: 1.2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.teal.shade50,
                                      blurRadius: 6,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      item['label'],
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: ConstColors.darkBlue,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 10),
                                    Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(color: ConstColors.darkBlue),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.add_circle_outline),
                                              color: Colors.teal,
                                              onPressed: () {
                                                setStateDialog(() {
                                                  item['count'] += 1;
                                                });
                                              },
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 4),
                                              child: Text(
                                                '${item['count']}',
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.remove_circle_outline),
                                              color: Colors.teal,
                                              onPressed: () {
                                                setStateDialog(() {
                                                  if (item['count'] > 0) item['count'] -= 1;
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                      ],
                    )),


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
            text:ConstStrings.PackingBag ,
            icon: Icons.add,
          ),

        ),
      ],
    );
  }
  // List<String> grades = ['الصف الأول', 'الصف الثاني', 'الصف الثالث'];
  // String? selectedGrade;
  //
  // List<Map<String, dynamic>> items = [
  //   {'label': 'حقيبة كبيرة', 'count': 2},
  //   {'label': 'حقيبة صغيرة', 'count': 2},
  //   {'label': 'دفتر انجليزي', 'count': 2},
  //   {'label': 'دفتر عربي', 'count': 2},
  //   {'label': 'أقلام حبر', 'count': 2},
  //   {'label': 'قلم رصاص', 'count': 2},
  //   {'label': 'ممحاة', 'count': 2},
  //   {'label': 'مبراة', 'count': 2},
  //
  // ];
  //
  // List<Widget> buildBagFillingDialogContent(void Function(void Function()) setStateDialog) {
  //   return [
  //     // ✅ Dropdown لاختيار الصف
  //     Row(
  //       children: [
  //         const SizedBox(width: 12),
  //         const Text('الصف الدراسي:', style: TextStyle(fontSize: 14)),
  //         const SizedBox(width: 12),
  //         Expanded(
  //           child: Container(
  //             decoration: BoxDecoration(
  //               border: Border.all(color: Colors.teal),
  //               borderRadius: BorderRadius.circular(8),
  //             ),
  //             padding: const EdgeInsets.symmetric(horizontal: 12),
  //             child: DropdownButton<String>(
  //               value: selectedGrade,
  //               isExpanded: true,
  //               underline: const SizedBox(),
  //               hint: const Text('اختر'),
  //               icon: const Icon(Icons.keyboard_arrow_down),
  //               items: grades.map((grade) {
  //                 return DropdownMenuItem<String>(
  //                   value: grade,
  //                   child: Text(grade),
  //                 );
  //               }).toList(),
  //               onChanged: (value) {
  //                 setStateDialog(() {
  //                   selectedGrade = value;
  //                 });
  //               },
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //     const SizedBox(height: 24),
  //
  //
  //     Wrap(
  //       alignment: WrapAlignment.center,
  //       runSpacing: 20,
  //       spacing: 20,
  //       children: items.map((item) {
  //         return Container(
  //           width: 110,
  //           padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(12),
  //             border: Border.all(color: Colors.teal.shade200, width: 1.2),
  //             boxShadow: [
  //               BoxShadow(
  //                 color: Colors.teal.shade50,
  //                 blurRadius: 6,
  //                 offset: const Offset(0, 3),
  //               ),
  //             ],
  //           ),
  //           child: Column(
  //             children: [
  //               Text(
  //                 item['label'],
  //                 style: const TextStyle(
  //                   fontSize: 13,
  //                   fontWeight: FontWeight.bold,
  //                   color: ConstColors.darkBlue,
  //                 ),
  //                 textAlign: TextAlign.center,
  //               ),
  //               const SizedBox(height: 10),
  //               Container(
  //                 decoration: BoxDecoration(
  //                   border: Border.all(color: Colors.teal),
  //                   borderRadius: BorderRadius.circular(8),
  //                 ),
  //                 child: FittedBox(
  //                   fit: BoxFit.scaleDown,
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.center,
  //                     children: [
  //                       IconButton(
  //                         icon: const Icon(Icons.add_circle_outline),
  //                         color: Colors.teal,
  //                         onPressed: () {
  //                           setStateDialog(() {
  //                             item['count'] += 1;
  //                           });
  //                         },
  //                       ),
  //                       Padding(
  //                         padding: const EdgeInsets.symmetric(horizontal: 4),
  //                         child: Text(
  //                           '${item['count']}',
  //                           style: const TextStyle(
  //                             fontSize: 15,
  //                             fontWeight: FontWeight.bold,
  //                             color: Colors.black,
  //                           ),
  //                         ),
  //                       ),
  //                       IconButton(
  //                         icon: const Icon(Icons.remove_circle_outline),
  //                         color: Colors.teal,
  //                         onPressed: () {
  //                           setStateDialog(() {
  //                             if (item['count'] > 0) item['count'] -= 1;
  //                           });
  //                         },
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         );
  //       }).toList(),
  //     ),
  //
  //   ];
  // }


}
