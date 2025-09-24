import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/Save_thing.dart';
import 'package:kccd_web/bloc/getStationeryItems%20cubit/getStationeryItems_cubit.dart';
import 'package:kccd_web/bloc/getStationeryItems%20cubit/getStationeryItems_state.dart';

import '../../bloc/ CreateSchoolBag/CreateSchoolBagCubit.dart';
import '../../bloc/ CreateSchoolBag/CreateSchoolBagState.dart';

import '../../bloc/GetSchoolBags/GetSchoolBagsCubit.dart';
import '../../bloc/GetSchoolBags/GetSchoolBagsState.dart';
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
import '../../models/GetSchoolBagsModel.dart';
import '../../shared/network/end_point.dart';

class SponsorshipAdminStationeryInKindDonationsScreen extends StatelessWidget {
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
            // actions: const [
            //
            //
            //   Padding(
            //     padding: EdgeInsets.symmetric(horizontal: 16),
            //     child: Center(
            //       child: Text(
            //         ConstStrings.TotalNumberOfBags + ": 300",
            //         style: TextStyle(fontSize: 16, color: Colors.white),
            //       ),
            //     ),
            //   )
            // ],
          ),
          body: MultiBlocProvider(
            providers: [
              // BlocProvider(
              //   create: (context) => CreateSchoolBagCubit(),
              // ),
              BlocProvider(
                create: (context) => GetSchoolBagsCubit()..getSchoolBags(),
              ),

            ],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 300,
                  child: TabBar(
                    labelColor: ConstColors.darkBlue,
                    indicatorColor: ConstColors.darkBlue,
                    dividerColor: Colors.white,
                    tabs: const [
                      Tab(text: ConstStrings.TheElements),
                      Tab(text: ConstStrings.bags),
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
      ),
    );
  }

  /// ========================= تبويب العناصر =========================
  Widget buildElementsTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        BlocBuilder<getStationeryItemsCubit, getStationeryItemsState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  children: [
                    buildCustomTableHeader(
                      [
                        CustomTableCell(
                          text: ConstStrings.type,
                          textColor: ConstColors.darkBlue,
                        ),
                        CustomTableCell(
                          text: ConstStrings.currentQuantity,
                          textColor: ConstColors.darkBlue,
                        ),
                        CustomTableCell(
                          text: ConstStrings.minimumQuantity,
                          textColor: ConstColors.darkBlue,
                        ),
                        CustomTableCell(
                          text: ConstStrings.unitPrice,
                          textColor: ConstColors.darkBlue,
                        ),
                        CustomTableCell(
                          text: ConstStrings.description,
                          textColor: ConstColors.darkBlue,
                        ),
                        CustomTableCell(
                          text: ConstStrings.status,
                          textColor: ConstColors.darkBlue,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ConditionalBuilder(
                      condition: state is getStationeryItemsSuccessState,
                      builder: (context) {
                        final cubit = getStationeryItemsCubit.get(context);
                        final list = cubit.GetStationeryItemsModel?.items ?? [];

                        if (list.isEmpty) {
                          return Column(
                            children: const [
                              SizedBox(height: 200),
                              Center(child: Text("لا توجد عناصر")),
                            ],
                          );
                        }

                        return SizedBox(
                          width: 1202,
                          height: screenHeight * 0.7,
                          child: ListView.builder(
                            itemCount: list.length,
                            itemBuilder: (context, index) {
                              final element = list[index];

                              return buildCustomTableRow(
                                cells: [
                                  CustomTableCell(text: element.name),
                                  CustomTableCell(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        BlocProvider(
                                          create: (context) =>
                                              updateItemQuantityCubit(),
                                          child: BlocConsumer<
                                              updateItemQuantityCubit,
                                              updateItemQuantityState>(
                                            listener: (context, state) {
                                              if (state
                                              is updateItemQuantitySuccessState) {
                                                Navigator.of(context).pop();
                                                getStationeryItemsCubit.get(
                                                    context)
                                                    .GetStationeryItems();
                                                showTopLeftSnackbar(
                                                    context,
                                                    updateItemQuantityCubit.get(
                                                        context)
                                                        .UpdateItemQuantityModel!
                                                        .message);
                                              }
                                              if (state
                                              is updateItemQuantityErrorState) {
                                                showTopLeftSnackbar(
                                                  context,
                                                  state.error,
                                                  isError: true,
                                                );
                                              }
                                            },
                                            builder: (context, state) {
                                              return Tooltip(
                                                message: 'تعديل كمية العنصر',
                                                child: GestureDetector(
                                                  onTap: () {
                                                    final _formKey =
                                                    GlobalKey<FormState>();
                                                    final number =
                                                    TextEditingController();
                                                    final price =
                                                    TextEditingController();
                                                    bool isDonation = false;
                                                    final donorName =
                                                    TextEditingController();
                                                    final donorPhone =
                                                    TextEditingController();
                                                    showCustomDialog(
                                                      context: context,
                                                      title: 'تعديل الكمية',
                                                      contentBuilder:
                                                          (setStateDialog) {
                                                        return [
                                                          Form(
                                                            key: _formKey,
                                                            child: Column(
                                                              children: [
                                                                buildTextFormField(
                                                                  controller:
                                                                  number,
                                                                  label:
                                                                  "الكمية",
                                                                  keyboardType:
                                                                  TextInputType
                                                                      .number,
                                                                  prefixIcon:
                                                                  Icons
                                                                      .numbers,
                                                                ),
                                                                const SizedBox(
                                                                    height: 20),
                                                                buildTextFormField(
                                                                  controller:
                                                                  price,
                                                                  label:
                                                                  ConstStrings
                                                                      .unitPrice,
                                                                  keyboardType:
                                                                  const TextInputType
                                                                      .numberWithOptions(
                                                                      decimal:
                                                                      true),
                                                                  prefixIcon: Icons
                                                                      .attach_money,
                                                                ),
                                                                const SizedBox(
                                                                    height: 20),
                                                                Text(
                                                                  "تبرع عيني؟",
                                                                  style:
                                                                  const TextStyle(
                                                                      fontWeight:
                                                                      FontWeight.bold),
                                                                ),
                                                                Row(
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                      RadioListTile<
                                                                          bool>(
                                                                        title: const Text(
                                                                            "نعم"),
                                                                        value:
                                                                        true,
                                                                        groupValue:
                                                                        isDonation,
                                                                        onChanged:
                                                                            (val) {
                                                                          setStateDialog(
                                                                                  () {
                                                                                isDonation =
                                                                                val!;
                                                                              });
                                                                        },
                                                                      ),
                                                                    ),
                                                                    Expanded(
                                                                      child:
                                                                      RadioListTile<
                                                                          bool>(
                                                                        title: const Text(
                                                                            "لا"),
                                                                        value:
                                                                        false,
                                                                        groupValue:
                                                                        isDonation,
                                                                        onChanged:
                                                                            (val) {
                                                                          setStateDialog(
                                                                                  () {
                                                                                isDonation =
                                                                                val!;
                                                                              });
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                if (isDonation)
                                                                  Column(
                                                                    children: [
                                                                      buildTextFormField(
                                                                        controller:
                                                                        donorName,
                                                                        label:
                                                                        "اسم المتبرع",
                                                                        prefixIcon:
                                                                        Icons.person,
                                                                      ),
                                                                      buildTextFormField(
                                                                        controller:
                                                                        donorPhone,
                                                                        label:
                                                                        "رقم هاتف المتبرع",
                                                                        prefixIcon:
                                                                        Icons.phone,
                                                                        keyboardType:
                                                                        TextInputType.phone,
                                                                      ),
                                                                    ],
                                                                  ),
                                                              ],
                                                            ),
                                                          ),
                                                        ];
                                                      },
                                                      primaryButtonText: "حفظ",
                                                      primaryButtonAction: () {
                                                        if (_formKey.currentState!
                                                            .validate()) {
                                                          updateItemQuantityCubit
                                                              .get(context)
                                                              .UpdateItemQuantity(
                                                            quantity: int.parse(
                                                                number.text),
                                                            unit_price:
                                                            double.parse(
                                                                price.text),
                                                            is_donation:
                                                            isDonation,
                                                            donor_name: isDonation
                                                                ? donorName.text
                                                                : null,
                                                            donor_phone: isDonation
                                                                ? donorPhone.text
                                                                : null,
                                                          );
                                                        }
                                                      },
                                                      secondaryButtonText:
                                                      "إلغاء",
                                                      secondaryButtonAction: () {
                                                        Navigator.pop(context);
                                                      },
                                                      primaryButtonIcon: Icons.add,
                                                    );
                                                  },
                                                  child: const Icon(Icons.edit,
                                                      size: 18,
                                                      color: Colors.blue),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(element.currentQuantity.toString()),
                                      ],
                                    ),
                                  ),
                                  CustomTableCell(
                                      text: element.minimumQuantity.toString()),
                                  CustomTableCell(
                                      text: element.unitPrice.toString()),
                                  CustomTableCell(text: element.description),
                                  CustomTableCell(text: element.status),
                                ],
                              );
                            },
                          ),
                        );
                      },
                      fallback: (context) {
                        if (state is getStationeryItemsLoadingState) {
                          return const Center(
                              child: CircularProgressIndicator(
                                  color: ConstColors.darkBlue));
                        }
                        if (state is getStationeryItemsErrorState) {
                          return Center(child: Text("خطأ: ${state.error}"));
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

        /// زر إضافة عنصر جديد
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
                  showTopLeftSnackbar(
                      context,
                      addItemCubit.get(context).AddItemModel!.message);
                }
              },
              builder: (context, state) {
                return customButton(
                  color: ConstColors.orange,
                  icon: Icons.add,
                  text: ConstStrings.AddNewItem,
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  onPressed: () {
                    final _formKey = GlobalKey<FormState>();
                    final name = TextEditingController();
                    final desc = TextEditingController();
                    final price = TextEditingController();
                    final qty = TextEditingController();
                    final minQty = TextEditingController();
                    bool isDonation = false;
                    final donorName = TextEditingController();
                    final donorPhone = TextEditingController();

                    showCustomDialog(
                      context: context,
                      title: "إضافة عنصر جديد",
                      contentBuilder: (setStateDialog) {
                        return [
                          Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                buildTextFormField(
                                    controller: name,
                                    label: "اسم العنصر",
                                    prefixIcon: Icons.title),
                                buildTextFormField(
                                    controller: desc,
                                    label: "الوصف",
                                    prefixIcon: Icons.description),
                                buildTextFormField(
                                    controller: qty,
                                    label: "الكمية",
                                    prefixIcon: Icons.numbers,
                                    keyboardType: TextInputType.number),
                                buildTextFormField(
                                    controller: minQty,
                                    label: "الحد الأدنى",
                                    prefixIcon: Icons.warning,
                                    keyboardType: TextInputType.number),
                                buildTextFormField(
                                    controller: price,
                                    label: ConstStrings.unitPrice,
                                    prefixIcon: Icons.attach_money,
                                    keyboardType:
                                    TextInputType.numberWithOptions(
                                        decimal: true)),

                                /// تبرع؟
                                const SizedBox(height: 20),
                                Text("تبرع عيني؟",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold)),
                                Row(
                                  children: [
                                    Expanded(
                                      child: RadioListTile<bool>(
                                        title: const Text("نعم"),
                                        value: true,
                                        groupValue: isDonation,
                                        onChanged: (v) {
                                          setStateDialog(() {
                                            isDonation = v!;
                                          });
                                        },
                                      ),
                                    ),
                                    Expanded(
                                      child: RadioListTile<bool>(
                                        title: const Text("لا"),
                                        value: false,
                                        groupValue: isDonation,
                                        onChanged: (v) {
                                          setStateDialog(() {
                                            isDonation = v!;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                if (isDonation)
                                  Column(
                                    children: [
                                      buildTextFormField(
                                          controller: donorName,
                                          label: "اسم المتبرع",
                                          prefixIcon: Icons.person),
                                      buildTextFormField(
                                          controller: donorPhone,
                                          label: "هاتف المتبرع",
                                          prefixIcon: Icons.phone,
                                          keyboardType: TextInputType.phone),
                                    ],
                                  )
                              ],
                            ),
                          )
                        ];
                      },
                      primaryButtonText: "حفظ",
                      primaryButtonAction: () {
                        if (_formKey.currentState!.validate()) {
                          addItemCubit.get(context).AddItem(
                            name: name.text,
                            description: desc.text,
                            unit_price: double.parse(price.text),
                            initial_quantity: int.parse(qty.text),
                            minimum_quantity: int.parse(minQty.text),
                            is_donation: isDonation,
                            donor_name:
                            isDonation ? donorName.text : null,
                            donor_phone:
                            isDonation ? donorPhone.text : null,
                          );
                        }
                      },
                      secondaryButtonText: "إلغاء",
                      secondaryButtonAction: () {
                        Navigator.pop(context);
                      },
                      primaryButtonIcon: Icons.add,
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  /// ========================= تبويب الحقائب =========================
  Widget buildBagsTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        BlocBuilder<GetSchoolBagsCubit, GetSchoolBagsState>(
          builder: (context, state) {
            if (state is GetSchoolBagsLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is GetSchoolBagsErrorState) {
              return Center(child: Text("خطأ: ${state.error}"));
            } else if (state is GetSchoolBagsSuccessState) {
              final cubit = GetSchoolBagsCubit.get(context);
              final bags = cubit.getSchoolBagsModel?.schoolBags ?? [];

              if (bags.isEmpty) {
                return const Center(child: Text("لا توجد حقائب"));
              }

              return Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // الهيدر
                        SizedBox(
                          width: 1000,
                          child: buildCustomTableHeader([
                            CustomTableCell(text: "الوصف", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "الصف", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "عدد الحقائب", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "السنة الدراسية", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "التكلفة", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "الإجراءات", textColor: ConstColors.darkBlue),
                          ]),
                        ),
                        const SizedBox(height: 4),
                        // الجسم
                        Expanded(
                          child: SizedBox(
                            width: 1000,
                            child: ListView.builder(
                              itemCount: bags.length,
                              itemBuilder: (context, index) {
                                final bag = bags[index];

                                return buildCustomTableRow(
                                  cells: [
                                    CustomTableCell(text: bag.description),
                                    CustomTableCell(text: bag.grade),
                                    CustomTableCell(text: bag.bagCount.toString()),
                                    CustomTableCell(text: bag.academicYear),
                                    CustomTableCell(text: bag.totalCost.toString()),
                                    CustomTableCell(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.visibility, color: Colors.blue),
                                            onPressed: () => _showBagDetailsDialog(context, bag),
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.delete, color: Colors.red),
                                            onPressed: () {
                                              // TODO: استدعاء Cubit خاص للحذف
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            return const SizedBox();
          },
        ),

        // زر تعبئة حقيبة جديدة
        Positioned(
          bottom: 16,
          left: 16,
          child: customButton(
            color: ConstColors.orange,
            icon: Icons.work,
            text: "تعبئة حقيبة جديدة",
            textColor: Colors.white,
            iconColor: Colors.white,
            onPressed: () => _showCreateBagDialog(context),
          ),
        ),
      ],
    );
  }

  /// ========================= ديالوج تعبئة حقيبة جديدة =========================
  void _showCreateBagDialog(BuildContext context) {
    final descriptionController = TextEditingController();
    final academicYearController = TextEditingController();
    final List<String> grades = [
      "الصف الأول","الصف الثاني","الصف الثالث","الصف الرابع","الصف الخامس",
      "الصف السادس","الصف السابع","الصف الثامن","الصف التاسع",
      "الصف الأول الثانوي","الصف الثاني الثانوي","الصف الثالث الثانوي",
    ];
    String? selectedGrade;
    Map<int, int> selectedItems = {}; // لتخزين العناصر المختارة وكمية كل عنصر

    showCustomDialog(
      context: context,
      title: "تعبئة الحقيبة",
      primaryButtonText: "حفظ",
      primaryButtonIcon: Icons.save,
      primaryButtonAction: () {
        context.read<CreateSchoolBagCubit>().createSchoolBag(
          description: descriptionController.text,
          grade: selectedGrade ?? "",
          academicYear: academicYearController.text,
          bagCount: 1,
          items: selectedItems.entries
              .map((e) => {"item_id": e.key, "quantity": e.value})
              .toList(),
        );
        Navigator.pop(context);
        GetSchoolBagsCubit.get(context).getSchoolBags();
      },
      secondaryButtonText: "إلغاء",
      secondaryButtonIcon: Icons.cancel,
      secondaryButtonAction: () => Navigator.pop(context),
      customHeight: 600,
      contentBuilder: (setStateDialog) {
        return [
          // استخدام BlocProvider محلي لجلب العناصر عند فتح الـ Dialog
          BlocProvider(
            create: (context) => getStationeryItemsCubit()..GetStationeryItems(),
            child: BlocBuilder<getStationeryItemsCubit, getStationeryItemsState>(
              builder: (context, state) {
                if (state is getStationeryItemsLoadingState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is getStationeryItemsErrorState) {
                  return Center(child: Text("خطأ: ${state.error}"));
                } else if (state is getStationeryItemsSuccessState) {
                  final items = getStationeryItemsCubit.get(context).GetStationeryItemsModel?.items ?? [];

                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildTextFormField(
                          controller: descriptionController,
                          label: "الوصف",
                        ),
                        const SizedBox(height: 10),
                        DropdownButtonFormField<String>(
                          value: selectedGrade,
                          decoration: const InputDecoration(
                            labelText: "الصف",
                            border: OutlineInputBorder(),
                          ),
                          items: grades.map((grade) {
                            return DropdownMenuItem(
                              value: grade,
                              child: Text(grade),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setStateDialog(() => selectedGrade = value);
                          },
                        ),
                        const SizedBox(height: 10),
                        buildTextFormField(
                          controller: academicYearController,
                          label: "السنة الدراسية",
                        ),
                        const SizedBox(height: 20),
                        const Text("اختيار العناصر:"),
                        const SizedBox(height: 10),
                        ...items.map((e) {
                          int quantity = selectedItems[e.id] ?? 0;
                          int maxQuantity = e.currentQuantity ?? 0;
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text("${e.name} (المتوفر: $maxQuantity)"),
                                ),
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.remove),
                                      onPressed: () {
                                        if (quantity > 0) {
                                          setStateDialog(() {
                                            selectedItems[e.id] = quantity - 1;
                                          });
                                        }
                                      },
                                    ),
                                    Text(quantity.toString()),
                                    IconButton(
                                      icon: const Icon(Icons.add),
                                      onPressed: () {
                                        if (quantity < maxQuantity) {
                                          setStateDialog(() {
                                            selectedItems[e.id] = quantity + 1;
                                          });
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ];
      },
    );
  }


  /// ✅ ديالوج التفاصيل
  void _showBagDetailsDialog(BuildContext context, SchoolBagData bag) {
    showCustomDialog(
      context: context,
      title: "تفاصيل الحقيبة ${bag.id})",
      primaryButtonText: "إغلاق",
      primaryButtonIcon: Icons.close,
      primaryButtonAction: () {
        Navigator.pop(context);
      },
      customHeight: 500,
      contentBuilder: (setStateDialog) {
        return [
          Text("الوصف: ${bag.description}"),
          Text("الصف: ${bag.grade}"),
         // Text("عدد الحقائب: ${bag.bagCount}"),
          Text("السنة الدراسية: ${bag.academicYear}"),
          Text("التكلفة الإجمالية: ${bag.totalCost}"),
          const Divider(),
          const Text("العناصر داخل الحقيبة:"),
          ...bag.items.map(
                (e) => ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text(e.stationeryItem.name),
              subtitle: Text("الكمية: ${e.quantity}"),
            ),
          ),
        ];
      },
    );
  }


}
