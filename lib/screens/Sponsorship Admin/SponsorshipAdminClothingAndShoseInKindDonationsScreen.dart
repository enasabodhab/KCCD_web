
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../Save_thing.dart';
import '../../bloc/ActivateShop cubit/ActivateShop_cubit.dart';
import '../../bloc/ActivateShop cubit/ActivateShop_state.dart';
import '../../bloc/AddCoupon cubit/AddCoupon_cubit.dart';
import '../../bloc/AddCoupon cubit/AddCoupon_state.dart';
import '../../bloc/AddShop cubit/AddShop_cubit.dart';
import '../../bloc/AddShop cubit/AddShop_state.dart';
import '../../bloc/DeactivateShop cubit/DeactivateShop_cubit.dart';
import '../../bloc/DeactivateShop cubit/DeactivateShop_state.dart';
import '../../bloc/GetAllCoupons cubit/GetAllCoupons_cubit.dart';
import '../../bloc/GetAllCoupons cubit/GetAllCoupons_state.dart';
import '../../bloc/GetAllShops cubit/GetAllShops_cubit.dart';
import '../../bloc/GetAllShops cubit/GetAllShops_state.dart';
import '../../bloc/GetShopByID cubit/GetShopByID_cubit.dart';
import '../../bloc/GetShopByID cubit/GetShopByID_state.dart';
import '../../bloc/UpdateCoupon cubit/UpdateCoupon_cubit.dart';
import '../../bloc/UpdateCoupon cubit/UpdateCoupon_state.dart';
import '../../bloc/UpdateShop cubit/UpdateShop_cubit.dart';
import '../../bloc/UpdateShop cubit/UpdateShop_state.dart';
import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';

class SponsorshipAdminClothingAndShoseInKindDonationsScreen extends StatefulWidget {

  SponsorshipAdminClothingAndShoseInKindDonationsScreen({super.key});

  @override
  State<SponsorshipAdminClothingAndShoseInKindDonationsScreen> createState() => _SponsorshipAdminClothingAndShoseInKindDonationsScreenState();
}

class _SponsorshipAdminClothingAndShoseInKindDonationsScreenState extends State<SponsorshipAdminClothingAndShoseInKindDonationsScreen> {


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

  String selectedStatus = "كل المحلات";
  int? selectedTypeId;
// 🟡 خريطة الحالات: ما يظهر في الواجهة مقابل ما يُرسل للـ API
  final Map<String, String?> statusOptions = {
    'كل المحلات': null,
    'المحلات الفعالة': 'فعال',
    'المحلات الغير فاعلة': 'غير فعال',
  };

  String selectedStatusKey = 'كل المحلات';
  List<String> selectedCouponTypes = [];

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      _filter();
    });
    // تحميل البيانات الأولية عند فتح الشاشة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      GetAllCouponsCubit.get(context).getAllCoupons();
    });
  }

  void _filter() {
    GetAllShopsCubit.get(context).getAllShops(
      status: statusOptions[selectedStatusKey],
      typeIds: selectedTypeId != null ? [selectedTypeId!] : null,
    );
  }

  bool get _showTypeFilters =>
      statusOptions[selectedStatusKey] == 'فعال' ||statusOptions[selectedStatusKey] == 'غير فعال' || statusOptions[selectedStatusKey] == null;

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
            // actions: const [
            //   Padding(
            //     padding: EdgeInsets.symmetric(horizontal: 16),
            //     child: Center(
            //       child: Text(
            //         ConstStrings.TotalNumberOfCoupons+": 300",
            //         style: TextStyle(fontSize: 16, color: Colors.white),
            //       ),
            //     ),
            //   )
            // ],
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
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 100,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                PopupMenuButton<String>(
                  tooltip: "فلترة",
                  onSelected: (String newKey) {
                    setState(() {
                      selectedStatusKey = newKey;
                      if (!_showTypeFilters) {
                        selectedTypeId = null;
                      }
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
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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

                const SizedBox(width: 20),

                // إزالة Positioned من هنا ووضع المحتوى مباشرة في Row
                Expanded(
                  child: _showTypeFilters
                      ? SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        FilterButton(
                          text: 'الكل',
                          isSelected: selectedTypeId == null,
                          onTap: () {
                            setState(() => selectedTypeId = null);
                            _filter();
                          },
                        ),
                        const SizedBox(width: 8),
                        ...[
                          {'id': 1, 'label': 'محلات الألبسة'},
                          {'id': 2, 'label': 'محلات الأحذية'},

                        ].map((type) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: FilterButton(
                            text: '${type['label']}',
                            isSelected: selectedTypeId == type['id'],
                            onTap: () {
                              setState(() => selectedTypeId = type['id'] as int);
                              _filter();
                            },
                          ),
                        )),
                      ],
                    ),
                  )
                      : const SizedBox(), // لا شيء إذا لم تظهر الأزرار
                ),
              ],
            ),
          ),
        ),

        // باقي المحتوى يجب أن يكون في Positioned أخرى
        Positioned(
          top: 75, // تحت عنصر الفلترة
          left: 0,
          right: 0,
          bottom: 0,
          child: BlocBuilder<GetAllShopsCubit, GetAllShopsState>(
            builder:(context, state) {
              return  Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Column(
                    children: [
                      // _buildTableHeader(),
                      buildCustomTableHeader(
                        [
                          CustomTableCell(text: ConstStrings.StoreName, textColor: ConstColors.darkBlue),
                          CustomTableCell(text: ConstStrings.TypeOfStore, textColor: ConstColors.darkBlue),
                          CustomTableCell(text: ConstStrings.Address, textColor: ConstColors.darkBlue),
                          CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
                          // CustomTableCell(text: ConstStrings.Address, textColor: ConstColors.darkBlue),
                          CustomTableCell(text: "", isIcon: true),
                          CustomTableCell(text: "", isIcon: true),
                          CustomTableCell(text: "", isIcon: true),

                        ],
                      ),
                      const SizedBox(height: 4),
                      ConditionalBuilder(
                        condition: state is GetAllShopsSuccessState,
                        builder: (context) {
                          final cubit = GetAllShopsCubit.get(context);
                          final list = cubit.getAllShopsModel.shops;

                          if (list.isEmpty) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,

                              children: [
                                SizedBox(height: 200,),
                                Center(child: Text(" لا توجد محلات ")),
                              ],
                            );
                          }

                          return  SizedBox(
                            width: 982,
                            height: screenHeight * 0.6,
                            child: ListView.builder(
                              itemCount: list.length,
                              itemBuilder: (context, index) {
                                final store = list[index];
                                return buildCustomTableRow(
                                  cells: [
                                    CustomTableCell(text: store.shopName),

                                    // CustomTableCell(text: store.types[index].typeName),
                                    CustomTableCell(
                                      text: store.types.map((type) => type.typeName).join('، '),
                                    ),
                                    CustomTableCell(text: store.address),
                                    CustomTableCell(text: store.status),



                                    BlocProvider(
                                      create: (context) => GetShopByIDCubit()..getShopByID(store.id), // تمرير store.id هنا
                                      child: BlocConsumer<GetShopByIDCubit, GetShopByIDState>(
                                        listener: (context, state) {
                                          // يمكنك إضافة Listener إذا needed
                                        },
                                        builder: (context, state) {
                                          final cubit = GetShopByIDCubit.get(context);

                                          return CustomTableCell(
                                            child: Tooltip(
                                              message: 'عرض تفاصيل المحل',
                                              child: IconButton(
                                                icon: const Icon(Icons.info_outline, color: ConstColors.orange),
                                                onPressed: () {
                                                  // saveThing.shopId = store.id;

                                                  showCustomDialog(
                                                    context: context,
                                                    title: "عرض تفاصيل المحل",
                                                    contentBuilder: (setStateDialog) {
                                                      // التحقق من حالة التحميل والبيانات
                                                      if (state is GetShopByIDLoadingState) {
                                                        return [
                                                          Center(child: CircularProgressIndicator(color: ConstColors.darkBlue))
                                                        ];
                                                      }

                                                      if (state is GetShopByIDErrorState) {
                                                        return [
                                                          Center(child: Text("حدث خطأ: ${state.error}"))
                                                        ];
                                                      }

                                                      if (state is GetShopByIDSuccessState && cubit.getShopByIDModel != null) {
                                                        return [
                                                          SingleChildScrollView(
                                                            child: Column(
                                                              children: [
                                                                buildInfoRow(Icons.store, ConstStrings.StoreName, cubit.getShopByIDModel!.shopName),
                                                                const SizedBox(height: 20),
                                                                buildInfoRow(Icons.checkroom, ConstStrings.TypeOfStore, cubit.getShopByIDModel!.types.map((type) => type.typeName).join('، ')),
                                                                const SizedBox(height: 20),
                                                                buildInfoRow(Icons.location_on, ConstStrings.Address, cubit.getShopByIDModel!.address),
                                                                const SizedBox(height: 20),
                                                                buildInfoRow(Icons.phone, 'رقم الموبايل', cubit.getShopByIDModel!.phoneNumber),
                                                                const SizedBox(height: 20),
                                                                buildInfoRow(Icons.phone, 'رقم الهاتف الأرضي', cubit.getShopByIDModel!.landLineNumber),
                                                                const SizedBox(height: 20),
                                                                buildInfoRow(Icons.info,"الحالة", cubit.getShopByIDModel!.status),
                                                                const SizedBox(height: 20),
                                                                // يمكنك إضافة المزيد من المعلومات هنا
                                                              ],
                                                            ),
                                                          ),
                                                        ];
                                                      }

                                                      // حالة افتراضية إذا لم تكن هناك بيانات
                                                      return [
                                                        Center(child: Text("لا توجد بيانات للمتجر"))
                                                      ];
                                                    },
                                                    primaryButtonText: "إغلاق",
                                                    primaryButtonIcon: Icons.cancel_outlined,
                                                    primaryButtonAction: () {
                                                      Navigator.of(context).pop();
                                                    },
                                                  );
                                                },
                                              ),
                                            ),
                                            isIcon: true,
                                          );
                                        },
                                      ),
                                    ),

                                    BlocProvider(
                                      create: (context) => UpdateShopCubit(),
                                      child: BlocConsumer<UpdateShopCubit, UpdateShopState>(
                                        listener: (context, state) {
                                          if (state is UpdateShopSuccessState) {
                                            Navigator.of(context).pop();
                                            _filter();
                                            showTopLeftSnackbar(context, UpdateShopCubit.get(context).updateShopModel!.message);
                                          }
                                          if (state is UpdateShopErrorState) {
                                            showTopLeftSnackbar(context, state.error, isError: true);
                                          }
                                        },
                                        builder:(context, state){
                                          return CustomTableCell(
                                            child: Tooltip(
                                              message:' تعديل معلومات المحل',
                                              child: IconButton(
                                                icon: const Icon(Icons.edit, color: Colors.blue),
                                                onPressed: (){
                                                  saveThing.shopId=store.id;

                                                  final _formKey = GlobalKey<FormState>();
                                                  final StoreNameController = TextEditingController(text: store.shopName);
                                                  final AddresController = TextEditingController(text: store.address);
                                                  final PhoneNumberController = TextEditingController(text: store.phoneNumber);
                                                  final LandLineNumberController = TextEditingController(text: store.landLineNumber);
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
                                                    title: "تعديل معلومات المحل",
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
                                                                  "يرجى إدخال المعلومات الجديدة للمحل :",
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
                                                        UpdateShopCubit.get(context).updateShop(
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
                                              ),
                                            ),
                                            isIcon: true,
                                          );
                                        },
                                      ),
                                    ),

                                    if(store.status=="غير فعال")
                                      BlocProvider(
                                        create: (context) => ActivateShopCubit(),

                                        child: BlocConsumer<ActivateShopCubit, ActivateShopState>(
                                          listener: (context, state) {
                                            if (state is ActivateShopSuccessState) {
                                              Navigator.of(context).pop();
                                              _filter();// إغلاق النافذة
                                              showTopLeftSnackbar(context, ActivateShopCubit.get(context).activateShopModel!.message);
                                            } else if (state is ActivateShopErrorState) {
                                              Navigator.of(context).pop(); // إغلاق النافذة
                                              showTopLeftSnackbar(context, state.error, isError: true);
                                            }
                                          },
                                          builder:(context, state){
                                            return CustomTableCell(
                                              child: Tooltip(
                                                message: ' تفعيل المحل',
                                                child: IconButton(
                                                  icon: const Icon(Icons.undo, color: Colors.green),
                                                  onPressed: () {
                                                    saveThing.shopId=store.id;

                                                    showCustomDialog(
                                                      customHeight: 250,
                                                      customWidth: 250,
                                                      context: context,
                                                      title: "تأكيد   تفعيل المحل",
                                                      contentBuilder: (_) => [
                                                        const Text("هل أنت متأكد من  تفعيل المحل؟",
                                                            style: TextStyle(fontSize: 16)),
                                                      ],
                                                      primaryButtonText: "تأكيد",
                                                      primaryButtonIcon: Icons.check,
                                                      primaryButtonAction: () {
                                                        ActivateShopCubit.get(context).activateShop();
                                                      },
                                                      secondaryButtonText: "تجاهل",
                                                      secondaryButtonIcon: Icons.cancel,
                                                      secondaryButtonAction: () {
                                                        Navigator.of(context).pop(); // فقط أغلق النافذة
                                                      },
                                                    );
                                                  },
                                                ),
                                              ),
                                              isIcon: true,
                                            );
                                          },
                                        ),
                                      ),


                                    if(store.status=="فعال")
                                      BlocProvider(
                                        create: (context) => DeactivateShopCubit(),

                                        child: BlocConsumer<DeactivateShopCubit, DeactivateShopState>(
                                          listener: (context, state) {
                                            if (state is DeactivateShopSuccessState) {
                                              Navigator.of(context).pop(); // إغلاق النافذة
                                              _filter();
                                              showTopLeftSnackbar(context, DeactivateShopCubit.get(context).deactivateShopModel!.message);
                                            } else if (state is DeactivateShopErrorState) {
                                              Navigator.of(context).pop(); // إغلاق النافذة
                                              showTopLeftSnackbar(context, state.error, isError: true);
                                            }
                                          },
                                          builder:(context, state){
                                            return CustomTableCell(
                                              child: Tooltip(
                                                message:'إلغاء تفعيل المحل',
                                                child: IconButton(
                                                  icon: const Icon(Icons.delete_forever_outlined, color: Colors.red),
                                                  onPressed: () {
                                                    saveThing.shopId=store.id;

                                                    showCustomDialog(
                                                      customHeight: 250,
                                                      customWidth: 250,
                                                      context: context,
                                                      title: "تأكيد إلغاء تفعيل المحل",
                                                      contentBuilder: (_) => [
                                                        const Text("هل أنت متأكد من إلغاء تفعيل المحل؟",
                                                            style: TextStyle(fontSize: 16)),
                                                      ],
                                                      primaryButtonText: "تأكيد",
                                                      primaryButtonIcon: Icons.check,
                                                      primaryButtonAction: () {
                                                        DeactivateShopCubit.get(context).deactivateShop();
                                                      },
                                                      secondaryButtonText: "تجاهل",
                                                      secondaryButtonIcon: Icons.cancel,
                                                      secondaryButtonAction: () {
                                                        Navigator.of(context).pop(); // فقط أغلق النافذة
                                                      },
                                                    );
                                                  },
                                                ),
                                              ),
                                              isIcon: true,
                                            );
                                          },
                                        ),
                                      ),


                                  ],
                                );
                              },
                            ),
                          );
                        },
                        fallback: (context) {
                          if (state is GetAllShopsLoadingState) {
                            return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue));
                          } else if (state is GetAllShopsErrorState) {
                            return Center(child: Text("حدث خطأ: ${state.error}"));
                          }
                          return const SizedBox();
                        },
                      ),

                    ],
                  ),
                ),
              );
            } ,
          ),
        ),

        // زر الإضافة في الأسفل
        Positioned(
          bottom: 16,
          left: 16,
          child: BlocProvider(
            create: (context) => AddShopCubit(),
            child: BlocConsumer<AddShopCubit, AddShopState>(
              listener: (context, state) {
                if (state is AddShopSuccessState) {
                  Navigator.of(context).pop();
                  _filter();
                  showTopLeftSnackbar(context, AddShopCubit.get(context).addShopModel!.message);
                }
                if (state is AddShopErrorState) {
                  showTopLeftSnackbar(context, state.error, isError: true);
                }
              },
              builder: (context, state) {
                return customButton(
                  textColor: Colors.white,
                  iconColor: Colors.white,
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

                  text: ConstStrings.Add_Store,
                  icon: Icons.add,
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget buildCouponsTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        // إضافة عناصر الفلترة في الأعلى
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 60,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  // زر فلترة بأنواع الكوبونات
                  FilterButton(
                    text: 'كل الأنواع',
                    isSelected: selectedCouponTypes.isEmpty,
                    onTap: () {
                      setState(() {
                        selectedCouponTypes.clear();
                      });
                      // استدعاء API بدون فلاتر
                      GetAllCouponsCubit.get(context).getAllCoupons();
                    },
                  ),
                  SizedBox(width: 8),
                  // أزرار أنواع الكوبونات
                  _buildFilterButton(ConstStrings.Summer_outfit),
                  SizedBox(width: 8),
                  _buildFilterButton(ConstStrings.WinterClothes),
                  SizedBox(width: 8),
                  _buildFilterButton(ConstStrings.SummerShoes),
                  SizedBox(width: 8),
                  _buildFilterButton(ConstStrings.WinterShoes),
                ],
              ),
            ),
          ),
        ),
        // في الواجهة، أضف مؤشراً يظهر عند التصفية
        // Positioned(
        //   top: 60,
        //   left: 0,
        //   right: 0,
        //   height: 30,
        //   child: Container(
        //     color: Colors.grey[100],
        //     padding: EdgeInsets.symmetric(horizontal: 16),
        //     child: Row(
        //       children: [
        //         if (selectedCouponTypes.isNotEmpty)
        //           Text(
        //             'مفلتر حسب: ${selectedCouponTypes.join("، ")}',
        //             style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        //           ),
        //         Spacer(),
        //         if (selectedCouponTypes.isNotEmpty)
        //           TextButton(
        //             onPressed: () {
        //               setState(() {
        //                 selectedCouponTypes.clear();
        //               });
        //               GetAllCouponsCubit.get(context).getAllCoupons();
        //             },
        //             child: Text('إلغاء الفلترة', style: TextStyle(fontSize: 12)),
        //           ),
        //       ],
        //     ),
        //   ),
        // ),
        Positioned(
          top: 60, // تحت عناصر الفلترة
          left: 0,
          right: 0,
          bottom: 0,
          child:
          BlocBuilder<GetAllCouponsCubit,GetAllCouponsState>(
            builder:(context, state) {
              return  Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Column(
                    children: [
                      buildCustomTableHeader(
                        [
                          CustomTableCell(text: ConstStrings.TypeOfCoupon,
                            textColor: ConstColors.darkBlue,),
                          CustomTableCell(text: ConstStrings.NumberOfCoupons ,
                            textColor: ConstColors.darkBlue,),
                          CustomTableCell(text:ConstStrings.valueOfCoupon,
                            textColor: ConstColors.darkBlue,),
                          CustomTableCell(text: "", isIcon: true),


                        ],
                      ),
                      const SizedBox(height: 4),
                      ConditionalBuilder(
                        condition: state is GetAllCouponsSuccessState,
                        builder: (context) {
                          final cubit = GetAllCouponsCubit.get(context);
                          final list = cubit.getAllCouponsModel.coupons;

                          if (list.isEmpty) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,

                              children: [
                                SizedBox(height: 200,),
                                Center(child: Text(" لا توجد كوبات ")),
                              ],
                            );
                          }

                          return  SizedBox(
                            width: 662,
                            height: screenHeight *0.6,
                            child: ListView.builder(
                              itemCount: list.length,
                              itemBuilder: (context, index) {
                                final Coupon  = list[index];

                                return buildCustomTableRow(
                                  cells: [
                                    CustomTableCell(text: Coupon.couponType),
                                    CustomTableCell(text: '${Coupon.couponCount}'),
                                    CustomTableCell(text:' ${Coupon.couponValue}'),
                                    BlocProvider(
                                      create: (context) => UpdateCouponCubit(),
                                      child: BlocConsumer<UpdateCouponCubit, UpdateCouponState>(
                                        listener: (context, state) {
                                          if (state is UpdateCouponSuccessState) {
                                            Navigator.of(context).pop();
                                            GetAllCouponsCubit.get(context).getAllCoupons(  );

                                            showTopLeftSnackbar(context, UpdateCouponCubit.get(context).updateCouponModel!.message);
                                          }
                                          if (state is UpdateCouponErrorState) {
                                            showTopLeftSnackbar(context, state.error, isError: true);
                                          }
                                        },
                                        builder:(context, state){
                                          return CustomTableCell(
                                            child: Tooltip(
                                              message:' تعديل معلومات الكوبون',
                                              child: IconButton(
                                                icon: const Icon(Icons.edit, color: Colors.blue),
                                                onPressed: (){
                                                  saveThing.couponId=Coupon.id;

                                                  final _formKey = GlobalKey<FormState>();
                                                  final couponCountController = TextEditingController(text: Coupon.couponCount.toString());
                                                  final valueOfCouponController = TextEditingController(text: Coupon.couponValue.toString());




                                                  showCustomDialog(
                                                    context: context,
                                                    title: 'تعديل معلومات الكوبون',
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
                                                                  "يرجى إدخال معلومات الكوبون التي تريد تعديلها:",
                                                                  style: TextStyle(color: Colors.grey[600]),
                                                                ),
                                                                const SizedBox(height: 40),



                                                                inputFormFieldWithIcon(
                                                                    label: ConstStrings.valueOfCoupon,
                                                                    controller: valueOfCouponController,
                                                                    icon: Icons.attach_money,
                                                                    hint: ConstStrings.valueOfCoupon,

                                                                    validator: (val) {
                                                                      if (val == null || val.isEmpty) return "يرجى إدخال سعر الكوبون";
                                                                      // التحقق من أن القيمة رقمية
                                                                      final numericValue = int.tryParse(val);
                                                                      if (numericValue == null) {
                                                                        return "سعر الكوبون يجب أن يكون رقمًا وليس نصًا";
                                                                      }

                                                                      // التحقق من أن القيمة على الأقل 1
                                                                      if (numericValue < 1) {
                                                                        return "سعر الكوبون يجب أن يكون على الأقل 1";
                                                                      }

                                                                      // التحقق من أن عدد الخانات لا يتجاوز 6
                                                                      if (val.length > 6) {
                                                                        return "سعر الكوبون يجب ألا  يحتوي على أكثر من 6 خانات";
                                                                      }
                                                                      return null;

                                                                    }
                                                                ),
                                                                const SizedBox(height: 20),

                                                                inputFormFieldWithIcon(
                                                                    label: ConstStrings.NumberOfCoupons,
                                                                    controller: couponCountController,
                                                                    icon: Icons.numbers,
                                                                    hint: ConstStrings.NumberOfCoupons,

                                                                    validator: (val) {
                                                                      if (val == null || val.isEmpty) return "يرجى إدخال عدد الكوبونات";
                                                                      // التحقق من أن القيمة رقمية
                                                                      final numericValue = int.tryParse(val);
                                                                      if (numericValue == null) {
                                                                        return "عدد الكوبونات يجب أن يكون رقمًا وليس نصًا";
                                                                      }
                                                                      // التحقق من أن القيمة على الأقل 1
                                                                      if (numericValue < 1) {
                                                                        return "عدد الكوبونات يجب أن يكون على الأقل 1";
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
                                                        // استدعاء الكيوبت لإضافة الكوبون
                                                        UpdateCouponCubit.get(context).updateCoupon(
                                                          CouponCount:int.parse(couponCountController.text) ,
                                                          CouponValue:int.parse(valueOfCouponController.text) ,

                                                        );
                                                      }
                                                    },

                                                    secondaryButtonText: "تجاهل",
                                                    secondaryButtonIcon: Icons.cancel,
                                                    secondaryButtonAction: () {
                                                      Navigator.of(context).pop(); // إغلاق النافذة فقط
                                                    },
                                                  );

                                                },
                                              ),
                                            ),
                                            isIcon: true,
                                          );
                                        },
                                      ),
                                    ),


                                  ],
                                )
                                ;

                              },
                            ),
                          );
                        },
                        fallback: (context) {
                          if (state is GetAllCouponsLoadingState) {
                            return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue));
                          } else if (state is GetAllCouponsErrorState) {
                            return Center(child: Text("حدث خطأ: ${state.error}"));
                          }
                          return const SizedBox();
                        },
                      ),


                    ],
                  ),
                ),
              );
            } ,
          ),
        ),

        BlocProvider(
          create: (context) => AddCouponCubit(),
          child: BlocConsumer<AddCouponCubit,AddCouponState>(
            listener:(context, state)  {
              if(state is AddCouponSuccessState){
                Navigator.of(context).pop(); // إغلاق النافذة
                GetAllCouponsCubit.get(context).getAllCoupons(  );

                final model = AddCouponCubit.get(context).addCouponModel;
                if (model != null) {
                  showTopLeftSnackbar(context, model.message);
                  print(model.message);
                }



              }else if (state is AddCouponErrorState){
                print('error');

                print('error');
                print('error: ${state.error}');
                showTopLeftSnackbar(context,
                    state.error.toString(), isError: true);


              }

            },
            builder: (context, state) {
              return Positioned(
                bottom: 16,
                left: 16,
                child: customButton(
                  textColor:  Colors.white,
                  iconColor:  Colors.white,
                  color: ConstColors.orange,
                  onPressed: (){
                    final _formKey = GlobalKey<FormState>();
                    final couponCountController = TextEditingController();
                    final valueOfCouponController = TextEditingController();
                    String? selectedTypeCoupon;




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
                                  buildDropdownField(
                                    label:ConstStrings.TypeOfCoupon ,
                                    items: ['لباس صيفي', 'لباس شتوي', 'حذاء صيفي', 'حذاء شتوي'],
                                    prefixIcon: Icons.checkroom,

                                    selectedValue: selectedTypeCoupon,
                                    onChanged: (value) {
                                      selectedTypeCoupon = value;
                                    },
                                  ),
                                  const SizedBox(height: 20),


                                  inputFormFieldWithIcon(
                                      label: ConstStrings.valueOfCoupon,
                                      controller: valueOfCouponController,
                                      icon: Icons.attach_money,
                                      hint: ConstStrings.valueOfCoupon,

                                      validator: (val) {
                                        if (val == null || val.isEmpty) return "يرجى إدخال سعر الكوبون";
                                        // التحقق من أن القيمة رقمية
                                        final numericValue = int.tryParse(val);
                                        if (numericValue == null) {
                                          return "سعر الكوبون يجب أن يكون رقمًا وليس نصًا";
                                        }

                                        // التحقق من أن القيمة على الأقل 1
                                        if (numericValue < 1) {
                                          return "سعر الكوبون يجب أن يكون على الأقل 1";
                                        }

                                        // التحقق من أن عدد الخانات لا يتجاوز 6
                                        if (val.length > 6) {
                                          return "سعر الكوبون يجب ألا  يحتوي على أكثر من 6 خانات";
                                        }
                                        return null;

                                      }
                                  ),
                                  const SizedBox(height: 20),

                                  inputFormFieldWithIcon(
                                      label: ConstStrings.NumberOfCoupons,
                                      controller: couponCountController,
                                      icon: Icons.numbers,
                                      hint: ConstStrings.NumberOfCoupons,

                                      validator: (val) {
                                        if (val == null || val.isEmpty) return "يرجى إدخال عدد الكوبونات";
                                        // التحقق من أن القيمة رقمية
                                        final numericValue = int.tryParse(val);
                                        if (numericValue == null) {
                                          return "عدد الكوبونات يجب أن يكون رقمًا وليس نصًا";
                                        }
                                        // التحقق من أن القيمة على الأقل 1
                                        if (numericValue < 1) {
                                          return "عدد الكوبونات يجب أن يكون على الأقل 1";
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
                          // استدعاء الكيوبت لإضافة الكوبون
                          AddCouponCubit.get(context).addCoupon(
                            CouponType: selectedTypeCoupon!,
                            CouponCount:int.parse(couponCountController.text) ,
                            CouponValue:int.parse(valueOfCouponController.text) ,

                          );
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

              );
            },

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
  Widget _buildFilterButton(String filterType) {
    return // إضافة تأثيرات عند النقر على الفلاتر
      FilterButton(
        text: filterType,
        isSelected: selectedCouponTypes.contains(filterType),
        onTap: () {
          setState(() {
            if (selectedCouponTypes.contains(filterType)) {
              selectedCouponTypes.remove(filterType);
            } else {
              selectedCouponTypes.add(filterType);
            }
          });

          // إضافة تأثير اهتزاز بسيط
          HapticFeedback.lightImpact();

          // استدعاء API مع الفلاتر بعد تأخير بسيط
          Future.delayed(Duration(milliseconds: 100), () {
            GetAllCouponsCubit.get(context).getAllCoupons(
              couponTypes: selectedCouponTypes.isNotEmpty ? selectedCouponTypes : null,
            );
          });
        },
      );
    //   FilterButton(
    //   text: filterType,
    //   isSelected: selectedCouponTypes.contains(filterType),
    //   onTap: () {
    //     setState(() {
    //       if (selectedCouponTypes.contains(filterType)) {
    //         selectedCouponTypes.remove(filterType);
    //       } else {
    //         selectedCouponTypes.add(filterType);
    //       }
    //     });
    //     // استدعاء API مع الفلاتر
    //     GetAllCouponsCubit.get(context).getAllCoupons(
    //       couponTypes: selectedCouponTypes.isNotEmpty ? selectedCouponTypes : null,
    //     );
    //   },
    // );
  }
}
