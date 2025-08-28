import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kccd_web/component/button_component.dart';

import '../constant/colors.dart';
import '../models/GetAllVolunteers_model.dart';


void showCustomDialog({
  required BuildContext context,
  required String title,
  required List<Widget> Function(void Function(void Function()) setStateDialog) contentBuilder,
  required String primaryButtonText,
  required IconData primaryButtonIcon,
  required VoidCallback primaryButtonAction,
   String? secondaryButtonText,
   IconData? secondaryButtonIcon,
   VoidCallback? secondaryButtonAction,


  double? customWidth,
  double? customHeight,
}) {
  final screenWidth = MediaQuery.of(context).size.width;
  final formKey = GlobalKey<FormState>();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: ConstColors.gray,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Container(
            // ✅ استخدم القيمة المرسلة إذا موجودة، وإلا استخدم الافتراضية
            width: customWidth ?? (screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5),
            height: customHeight ?? (screenWidth < 800 ? 500 : 600),   padding: const EdgeInsets.all(20),
            child: StatefulBuilder(
              builder: (context, setStateDialog) {
                return Form(
                  key: formKey,

                  child: Column(
                    children: [
                      // ✅ العنوان
                      Column(
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: ConstColors.darkBlue,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(height: 2, color: ConstColors.darkBlue),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // ✅ المحتوى
                      Expanded(
                        child: ListView(
                          children: contentBuilder(setStateDialog),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (secondaryButtonText != null && secondaryButtonAction != null)
                            customButton(
                              textColor: Colors.white,
                              iconColor: Colors.white,
                              text: secondaryButtonText!,
                              color: ConstColors.orange,
                              onPressed: secondaryButtonAction!,
                              icon: secondaryButtonIcon,
                            ),
                          customButton(
                            textColor: Colors.white,
                            iconColor: Colors.white,
                            text: primaryButtonText,
                            color: ConstColors.orange,
                            onPressed: primaryButtonAction,
                            icon: primaryButtonIcon,
                          ),
                        ],
                      ),

                    ],
                  ),
                );
              },
            ),
          ),
        ),
      );
    },
  );
}

Widget infoDisplay({required String label, required String value}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style:  TextStyle(fontSize: 16)),
       SizedBox(height: 6),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: ConstColors.white,
          border: Border.all(color: ConstColors.darkBlue),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(child: Text(value, style:  TextStyle(fontSize: 16))),
      ),
       SizedBox(height: 20),
    ],
  );
}
Widget categorySelector({
  required BuildContext context,
  required List<String> allCategories,
  required List<String> selectedCategories,
  required Function(List<String>) onCategoriesSelected,
}) {
  return StatefulBuilder(
    builder:(context, setState) =>  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text("اختر التصنيف", style: TextStyle(fontSize: 16)),
         SizedBox(height: 6),
        GestureDetector(
          onTap: () async {
            final result = await showDialog<List<String>>(
              context: context,
              builder: (context) {
                List<String> tempSelected = List.from(selectedCategories);
                return StatefulBuilder(
                  builder: (context, setStateDialog) {
                    return AlertDialog(
                      title:  Text("اختر التصنيفات"),
                      content: SingleChildScrollView(
                        child: Column(
                          children: allCategories.map((category) {
                            return CheckboxListTile(
                              value: tempSelected.contains(category),
                              title: Text(category),
                              onChanged: (checked) {
                                setStateDialog(() {
                                  checked == true
                                      ? tempSelected.add(category)
                                      : tempSelected.remove(category);
                                });
                              },
                            );
                          }).toList(),
                        ),
                      ),
                      actions: [
                      Row(
                        children: [
                          customButton(
                            textColor: Colors.white,
                            iconColor: Colors.white,
                            text: "تأكيد",
                            color: ConstColors.orange,
                            onPressed: () => Navigator.pop(context, tempSelected),
                            icon: Icons.check,
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context,null),
                            child: const Text("إلغاء"),
                          ),
                        ],
                      ),

                      ],
                    );
                  },
                );
              },
            );

            if (result != null) {
              // onSelected(result);
              setState(() {
                selectedCategories.clear();
                selectedCategories.addAll(result);
                onCategoriesSelected(result);
              });
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              color: ConstColors.white,
              border: Border.all(color: ConstColors.darkBlue),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                selectedCategories.isEmpty
                    ? "اختر"
                    : "تم اختيار ${selectedCategories.length} تصنيفات ",
                style:  TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
          ),
        ),
        // if (selectedCategories.isNotEmpty)
        //   Padding(
        //     padding:  EdgeInsets.only(top: 8.0),
        //     child: Wrap(
        //       spacing: 6,
        //       children: selectedCategories
        //           .map((e) => Chip(
        //         label: Text(e, style: const TextStyle(color: Colors.white)),
        //         backgroundColor: ConstColors.darkBlue,
        //       ))
        //           .toList(),
        //     ),
        //   ),
        if (selectedCategories.isNotEmpty) ...[
          SizedBox(height: 10),
          Wrap(
            spacing: 6,
            children: selectedCategories
                .map((e) => Chip(
              label: Text(e,
                style: TextStyle(color: Colors.white),),
              backgroundColor: ConstColors.darkBlue,



            ))
                .toList(),
          ),
        ],
         SizedBox(height: 20),
      ],
    ),
  );
}
Widget inputField({
  required String label,
  required TextEditingController controller,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 16)),
      const SizedBox(height: 6),
      Container(
        decoration: BoxDecoration(
          color: ConstColors.white,
          border: Border.all(color: ConstColors.darkBlue),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: TextField(
          controller: controller,
          decoration: const InputDecoration(
            border: InputBorder.none,
          ),
        ),
      ),
      const SizedBox(height: 20),
    ],
  );
}

Widget infoDropdownFormField({
  required String label,
  required List<String> options,
  required String? selectedValue,
  required void Function(String?) onChanged,
  String? Function(String?)? validator, // ⬅️ هاد ضفناه متل التابع الأول
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Text(label, style: GoogleFonts.cairo(fontSize: 13)), // نفس ستايل label
      const SizedBox(height: 6),
      DropdownButtonFormField<String>(
        value: selectedValue,
        validator: validator, // ⬅️ استخدم الفاليديتور المرسل من برّا
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          filled: true,
          fillColor: ConstColors.darkWhite, // نفس اللون من inputFormFieldWithIcon
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade600, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
        ),
        hint: Text("اختر $label", style: const TextStyle(color: Colors.grey)),
        isExpanded: true,
        items: options.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item, textDirection: TextDirection.rtl),
          );
        }).toList(),
        onChanged: onChanged,
      ),
      const SizedBox(height: 20),
    ],
  );
}

// Widget inputFormFieldWithIcon({
//   required String label,
//   required TextEditingController controller,
//   required IconData icon,
//   String? hint,
//   String? Function(String?)? validator,
//   TextInputType keyboardType = TextInputType.text,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       // Text(label, style: GoogleFonts.cairo(fontSize: 13)),
//       const SizedBox(height: 6),
//       TextFormField(
//         controller: controller,
//         keyboardType: keyboardType,
//         textDirection: TextDirection.rtl,
//         validator: validator,
//         style: const TextStyle(
//           color: Colors.black,
//           fontSize: 14,
//         ),
//         decoration: InputDecoration(
//           labelText: hint,
//           labelStyle: GoogleFonts.cairo(fontSize: 13),
//           hintTextDirection: TextDirection.rtl,
//           prefixIcon: Icon(icon, color: Colors.grey),
//           filled: true,
//           fillColor: ConstColors.darkWhite,
//           contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide(color: Colors.grey.shade400),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide(color: Colors.grey.shade600, width: 1.5),
//           ),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide(color: Colors.grey.shade400),
//           ),
//         ),
//       ),
//       const SizedBox(height: 20),
//     ],
//   );
// }

Widget inputFormFieldWithIcon({
  required String label,
  required TextEditingController controller,
  required IconData icon,
  String? hint,
  String? Function(String?)? validator,
  TextInputType keyboardType = TextInputType.text,
  List<TextInputFormatter>? inputFormatters, // إضافة هذه الخاصية
  void Function(String)? onChanged, // إضافة على سبيل الاحتياط
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 6),
      TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        textDirection: TextDirection.rtl,
        validator: validator,
        inputFormatters: inputFormatters, // استخدام inputFormatters هنا
        onChanged: onChanged, // استخدام onChanged إذا أضفتها
        style: const TextStyle(
          color: Colors.black,
          fontSize: 14,
        ),
        decoration: InputDecoration(
          labelText: hint,
          labelStyle: GoogleFonts.cairo(fontSize: 13),
          hintTextDirection: TextDirection.rtl,
          prefixIcon: Icon(icon, color: Colors.grey),
          filled: true,
          fillColor: ConstColors.darkWhite,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade600, width: 1.5),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
        ),
      ),
      const SizedBox(height: 20),
    ],
  );
}

Widget yesNoSelector({
  required String label,
  required String selectedValue, // "نعم" أو "لا"
  required Function(String) onChanged,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 16)),
      const SizedBox(height: 6),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: ["نعم", "لا"].map((option) {
          final isSelected = selectedValue == option;

          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(6),
              onTap: () => onChanged(option),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? ConstColors.darkBlue : Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: ConstColors.darkBlue),
                ),
                child: Row(
                  children: [
                    Text(
                      option,
                      style: TextStyle(
                        color: isSelected ? Colors.white : ConstColors.darkBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (isSelected) ...[
                      const SizedBox(width: 6),
                      const Icon(Icons.check, size: 25, color: Colors.green,
                      // weight: 1500,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
      const SizedBox(height: 20),
    ],
  );
}
Widget yesNoSelectorFormField({
  required String label,
  required String? selectedValue,
  required Function(String) onChanged,
  String? Function(String?)? validator,
}) {
  return FormField<String>(
    validator: validator,
    initialValue: selectedValue,
    builder: (state) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: ["نعم", "لا"].map((option) {
              final isSelected = selectedValue == option;
              return GestureDetector(
                onTap: () {
                  onChanged(option);
                  state.didChange(option);
                },
                child: Container(
                  margin: const EdgeInsets.only(left: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? ConstColors.darkBlue : Colors.white,
                    border: Border.all(color: ConstColors.darkBlue),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Text(
                        option,
                        style: TextStyle(
                          fontSize: 16,
                          color: isSelected ? Colors.white : ConstColors.darkBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (isSelected) ...[
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.check,
                          size: 20,
                          color: Colors.white,
                          weight: 700, // إظهار الأيقونة بشكل "أثخن"
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          if (state.hasError)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                state.errorText!,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.red,
                ),
              ),
            ),
          const SizedBox(height: 20),
        ],
      );
    },
  );
}




Future<void> showVolunteerSelectionDialog({
  required BuildContext context,
  required List<VolunteerModel> allVolunteers,
  required Function({
  required bool assignToAll,
  required List<int> selectedIds,
  required List<String> selectedNames,
  }) onSelected,
}) async {
  List<int> selectedIds = [];
  List<String> selectedNames = [];

  final TextEditingController searchController = TextEditingController();
  bool allSelected = false;

  final double screenWidth = MediaQuery.of(context).size.width;

  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: ConstColors.gray,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Container(
            width: screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5,
            height: screenWidth < 800 ? 500 : 600,
            padding: const EdgeInsets.all(20),
            child: StatefulBuilder(
              builder: (context, setState) {
                // ✅ فلترة المتطوعين
                List<VolunteerModel> filteredVolunteers = allVolunteers
                    .where((v) => v.fullName.contains(searchController.text))
                    .toList();

                return Column(
                  children: [
                    // ✅ العنوان
                    Column(
                      children: [
                        const Text(
                          "اختر متطوعين لإنجاز المهمة",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: ConstColors.darkBlue,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(height: 2, color: ConstColors.darkBlue),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ✅ البحث + تحديد الكل
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: searchController,
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              hintText: "ابحث عن متطوع",
                              prefixIcon: const Icon(Icons.search),
                              filled: true,
                              fillColor: ConstColors.darkWhite,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              if (allSelected) {
                                selectedIds.clear();
                                selectedNames.clear();
                              } else {
                                selectedIds = allVolunteers.map((v) => v.volunteerId).toList();
                                selectedNames = allVolunteers.map((v) => v.fullName).toList();
                              }
                              allSelected = !allSelected;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ConstColors.lightBloue,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(
                            allSelected ? "إلغاء تحديد الكل" : "تحديد الكل",
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // ✅ قائمة المتطوعين
                    Expanded(
                      child: ListView(
                        children: filteredVolunteers.map((volunteer) {
                          final isSelected = selectedIds.contains(volunteer.volunteerId);
                          return CheckboxListTile(
                            value: isSelected,
                            onChanged: (val) {
                              setState(() {
                                if (val == true) {
                                  selectedIds.add(volunteer.volunteerId);
                                  selectedNames.add(volunteer.fullName);
                                } else {
                                  selectedIds.remove(volunteer.volunteerId);
                                  selectedNames.remove(volunteer.fullName);
                                }
                              });
                            },
                            title: Text(volunteer.fullName),
                            controlAffinity: ListTileControlAffinity.leading,
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ✅ الأزرار السفلية
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        customButton(
                          textColor: Colors.white,
                          iconColor: Colors.white,
                          text: "إلغاء",
                          icon: Icons.cancel,
                          color: ConstColors.orange,
                          onPressed: () => Navigator.pop(context),
                        ),
                        customButton(
                          textColor: Colors.white,
                          iconColor: Colors.white,
                          text: "تم",
                          icon: Icons.done,
                          color: ConstColors.orange,
                          onPressed: () {
                            Navigator.pop(context);
                            if (allSelected || selectedIds.length == allVolunteers.length) {
                              onSelected(assignToAll: true, selectedIds: [], selectedNames: []);
                            } else {
                              onSelected(assignToAll: false, selectedIds: selectedIds, selectedNames: selectedNames);
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );
    },
  );
}
// Widget MultiSelectDialog<T>({
//   required BuildContext context,
//   required String title,
//   required String label,
//   required Map<String, T> items,
//   required List<T> selectedValues,
//   required Function(List<T>) onSelectionChanged,
//   IconData? prefixIcon,
//   Color? chipColor,
// }) {
//   final selectedItems = selectedValues
//       .map((value) => items.entries.firstWhere((e) => e.value == value).key)
//       .toList();
//
//   return StatefulBuilder(
//     builder: (context, setState) => Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: TextStyle(fontSize: 16)),
//         SizedBox(height: 6),
//         GestureDetector(
//           onTap: () async {
//             final result = await showDialog<List<String>>(
//               context: context,
//               builder: (context) {
//                 List<String> tempSelected = List.from(selectedItems);
//                 return StatefulBuilder(
//                   builder: (context, setStateDialog) {
//                     return AlertDialog(
//                       title: Text(title),
//                       content: SingleChildScrollView(
//                         child: Column(
//                           children: items.keys.map((item) {
//                             return CheckboxListTile(
//                               value: tempSelected.contains(item),
//                               title: Text(item),
//                               onChanged: (checked) {
//                                 setStateDialog(() {
//                                   checked == true
//                                       ? tempSelected.add(item)
//                                       : tempSelected.remove(item);
//                                 });
//                               },
//                             );
//                           }).toList(),
//                         ),
//                       ),
//                       actions: [
//                         Row(
//                           children: [
//                             customButton(
//                               textColor: Colors.white,
//                               iconColor: Colors.white,
//                               text: "تأكيد",
//                               color: ConstColors.orange,
//                               onPressed: () => Navigator.pop(context, tempSelected),
//                               icon: Icons.check,
//                             ),
//                             TextButton(
//                               onPressed: () => Navigator.pop(context, null),
//                               child: const Text("إلغاء"),
//                             ),
//                           ],
//                         ),
//                       ],
//                     );
//                   },
//                 );
//               },
//             );
//
//             if (result != null) {
//               final selected = result
//                   .map((item) => items[item]!)
//                   .toList();
//               setState(() {
//                 selectedValues.clear();
//                 selectedValues.addAll(selected);
//                 onSelectionChanged(selected);
//               });
//             }
//           },
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//             decoration: BoxDecoration(
//               color: ConstColors.white,
//               border: Border.all(color: ConstColors.darkBlue),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Row(
//               children: [
//                 if (prefixIcon != null) ...[
//                   Icon(prefixIcon, color: Colors.grey),
//                   SizedBox(width: 8),
//                 ],
//                 Expanded(
//                   child: Text(
//                     selectedItems.isEmpty
//                         ? "اختر"
//                         : "تم اختيار ${selectedItems.length}",
//                     style: TextStyle(fontSize: 16, color: Colors.grey),
//                   ),
//                 ),
//                 Icon(Icons.arrow_drop_down, color: Colors.grey),
//               ],
//             ),
//           ),
//         ),
//         if (selectedItems.isNotEmpty) ...[
//           SizedBox(height: 10),
//           Wrap(
//             spacing: 6,
//             children: selectedItems
//                 .map((e) => Chip(
//               label: Text(e, style: TextStyle(color: Colors.white)),
//               backgroundColor: chipColor ?? ConstColors.darkBlue,
//             ))
//                 .toList(),
//           ),
//         ],
//         SizedBox(height: 20),
//       ],
//     ),
//   );
// }
Widget MultiSelectDialog<T>({
  required BuildContext context,
  required String title,
  required String label,
  required Map<String, T> items,
  required List<T> selectedValues,
  required Function(List<T>) onSelectionChanged,
  IconData? prefixIcon,
  Color? chipColor,
}) {
  final selectedItems = selectedValues
      .map((value) => items.entries.firstWhere((e) => e.value == value).key)
      .toList();

  return StatefulBuilder(
    builder: (context, setState) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // إزالة نص Label من هنا ونقله داخل الحقل
        GestureDetector(
          onTap: () async {
            final result = await showDialog<List<String>>(
              context: context,
              builder: (context) {
                List<String> tempSelected = List.from(selectedItems);
                return StatefulBuilder(
                  builder: (context, setStateDialog) {
                    return AlertDialog(
                      title: Text(title),
                      content: SingleChildScrollView(
                        child: Column(
                          children: items.keys.map((item) {
                            return CheckboxListTile(
                              value: tempSelected.contains(item),
                              title: Text(item),
                              onChanged: (checked) {
                                setStateDialog(() {
                                  checked == true
                                      ? tempSelected.add(item)
                                      : tempSelected.remove(item);
                                });
                              },
                            );
                          }).toList(),
                        ),
                      ),
                      actions: [
                        Row(
                          children: [
                            customButton(
                              textColor: Colors.white,
                              iconColor: Colors.white,
                              text: "تأكيد",
                              color: ConstColors.orange,
                              onPressed: () => Navigator.pop(context, tempSelected),
                              icon: Icons.check,
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, null),
                              child: const Text("إلغاء"),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                );
              },
            );

            if (result != null) {
              final selected = result
                  .map((item) => items[item]!)
                  .toList();
              setState(() {
                selectedValues.clear();
                selectedValues.addAll(selected);
                onSelectionChanged(selected);
              });
            }
          },
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: label,
              labelStyle: GoogleFonts.cairo(fontSize: 13),
              prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
              suffixIcon: Icon(Icons.arrow_drop_down, color: Colors.grey),
              filled: true,
              fillColor: ConstColors.darkWhite,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade400),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade600, width: 1.5),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade400),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    selectedItems.isEmpty ? "اختر" : selectedItems.join(", "),
                    style: TextStyle(
                      fontSize: 14,
                      color: selectedItems.isEmpty ? Colors.grey : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (selectedItems.isNotEmpty) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            children: selectedItems
                .map((e) => Chip(
              label: Text(e, style: const TextStyle(color: Colors.white)),
              backgroundColor: chipColor ?? ConstColors.darkBlue,
            ))
                .toList(),
          ),
        ],
        const SizedBox(height: 20),
      ],
    ),
  );
}