import 'package:flutter/material.dart';
import 'package:kccd_web/component/button_component.dart';

import '../constant/colors.dart';

// void showCustomDialog({
//   required BuildContext context,
//   required String title,
//
//   required List<Map<String, dynamic>> fields1, // {'label': String, 'value': String}
//   required List<Map<String, dynamic>> fields2, // {'label': String, 'value': String}
//
//   required List<String> allCategories,
//   required List<String> selectedCategories,
//   required Function(List<String>) onCategoriesSelected,
//
//   required VoidCallback onPressed,
//
//
//
// }) {
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       final screenWidth = MediaQuery.of(context).size.width;
//       final screenHeight = MediaQuery.of(context).size.height;
//       return StatefulBuilder(
//         builder: (context, setState) {
//           double dialogWidth = MediaQuery.of(context).size.width * 0.5;
//           double dialogHeight = MediaQuery.of(context).size.height * 0.6;
//
//           if (MediaQuery.of(context).size.width < 800) {
//             dialogWidth = MediaQuery.of(context).size.width * 0.8;
//             dialogHeight = MediaQuery.of(context).size.height * 0.7;
//           }
//
//           return Dialog(
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             backgroundColor: ConstColors.gray,
//             child: Directionality(
//               textDirection: TextDirection.rtl,
//               child: Container(
//                 width: dialogWidth,
//                 height: dialogHeight,
//
//                 padding: EdgeInsets.all(20),
//                 child: Column(
//                   children: [
//                     Center(
//                       child: Column(
//                         children: [
//                           Text(
//                             title,
//                             style: TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: ConstColors.darkBlue,
//                             ),
//                           ),
//                           SizedBox(height: 4),
//                           Container(
//                             height: 2,
//                             color: ConstColors.darkBlue,
//                             margin: EdgeInsets.symmetric(horizontal: 10),
//                           ),
//                         ],
//                       ),
//                     ),
//                     SizedBox(height: 20),
//                     Expanded(
//                       child: SingleChildScrollView(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.stretch,
//                           children: [
//                             for (var field in fields1) ...[
//                               Text(field['label'], style: TextStyle(fontSize: 16)),
//                               SizedBox(height: 6),
//                               Container(
//                                 padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//                                 decoration: BoxDecoration(
//                                   color: ConstColors.white,
//                                   border: Border.all(color:ConstColors.darkBlue),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Center(child: Text(field['value'], style: TextStyle(fontSize: 16))),
//                               ),
//                               SizedBox(height: 20),
//                             ],
//
//                             Text("اختر التصنيف", style: TextStyle(fontSize: 16)),
//                             SizedBox(height: 6),
//
//                             GestureDetector(
//                               onTap: () async {
//                                 final result = await showDialog<List<String>>(
//                                   context: context,
//                                   builder: (context) {
//                                     List<String> tempSelected = List.from(selectedCategories);
//
//                                     return StatefulBuilder(
//                                       builder: (context, setStateDialog) {
//                                         return AlertDialog(
//                                           title: Text("اختر التصنيفات"),
//                                           content: SingleChildScrollView(
//                                             child: Column(
//                                               children: allCategories.map((category) {
//                                                 return CheckboxListTile(
//                                                   value: tempSelected.contains(category),
//                                                   title: Text(category),
//                                                   onChanged: (checked) {
//                                                     setStateDialog(() {
//                                                       if (checked == true) {
//                                                         tempSelected.add(category);
//                                                       } else {
//                                                         tempSelected.remove(category);
//                                                       }
//                                                     });
//                                                   },
//                                                 );
//                                               }).toList(),
//                                             ),
//                                           ),
//                                           actions: [
//                                             customButton(
//                                               iconColor:  Colors.white,
//                                               textColor:  Colors.white,
//                                               // size:Size(screenWidth * 0.06,screenHeight * 0.06),
//                                               // fontsize:  screenWidth * 0.009,
//                                               text: "تأكيد",
//                                               color: ConstColors.orange,
//                                               onPressed:()=>Navigator.pop(context, tempSelected),
//                                               icon: Icons.check,
//
//                                             ),
//                                             TextButton(
//                                               onPressed: () => Navigator.pop(context, null),
//                                               child: Text("إلغاء"),
//                                             ),
//                                             // ElevatedButton(
//                                             //   onPressed: () => Navigator.pop(context, tempSelected),
//                                             //   child: Text("تأكيد"),
//                                             // ),
//
//                                           ],
//                                         );
//                                       },
//                                     );
//                                   },
//                                 );
//
//                                 if (result != null) {
//                                   setState(() {
//                                     selectedCategories.clear();
//                                     selectedCategories.addAll(result);
//                                     onCategoriesSelected(result);
//                                   });
//                                 }
//                               },
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//                                 decoration: BoxDecoration(
//                                   color: ConstColors.white,
//                                   border: Border.all(color: ConstColors.darkBlue),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Text(
//                                   selectedCategories.isEmpty
//                                       ? "اختر"
//                                       : "تم اختيار ${selectedCategories.length} تصنيفات ",
//                                   style: TextStyle(fontSize: 16, color: Colors.black87),
//                                 ),
//                               ),
//                             ),
//                             if (selectedCategories.isNotEmpty) ...[
//                               SizedBox(height: 10),
//                               Wrap(
//                                 spacing: 6,
//                                 children: selectedCategories
//                                     .map((e) => Chip(
//                                   label: Text(e,
//                                     style: TextStyle(color: Colors.white),),
//                                   backgroundColor: ConstColors.darkBlue,
//
//
//
//                                 ))
//                                     .toList(),
//                               ),
//                             ],
//                             SizedBox(height: 20),
//
//                             for (var field in fields2) ...[
//                               Text(field['label'], style: TextStyle(fontSize: 16)),
//                               SizedBox(height: 6),
//                               Container(
//                                 padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//                                 decoration: BoxDecoration(
//                                   color: ConstColors.white,
//                                   border: Border.all(color: ConstColors.darkBlue),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Center(child: Text(field['value'], style: TextStyle(fontSize: 16))),
//                               ),
//                               SizedBox(height: 20),
//                             ],
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 20),
//                     Padding(
//
//                       padding: EdgeInsets.symmetric(
//                         horizontal: screenWidth * 0.07,
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           customButton(
//                             textColor:  Colors.white,
//                             iconColor:  Colors.white,
//                             // size:Size(screenWidth * 0.06,screenHeight * 0.06),
//                             // fontsize:  screenWidth * 0.009,
//                             text: "تجاهل",
//                             color: ConstColors.orange,
//                             onPressed: () => Navigator.pop(context),
//                             icon: Icons.undo,
//                           ),
//                           customButton(
//                             iconColor:  Colors.white,
//                               textColor:  Colors.white,
//                               // size:Size(screenWidth * 0.06,screenHeight * 0.06),
//                               // fontsize:  screenWidth * 0.009,
//                               text: "تأكيد",
//                               color: ConstColors.orange,
//                               onPressed:onPressed,
//                             icon: Icons.check,
//
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       );
//     },
//   );
// }
// void showCustomDialog({
//   required BuildContext context,
//   required String title,
//   required List<Widget> contentWidgets,
//   required VoidCallback onConfirm,
// }) {
//   final screenWidth = MediaQuery.of(context).size.width;
//
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return Dialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         backgroundColor: ConstColors.gray,
//         child: Directionality(
//           textDirection: TextDirection.rtl,
//           child: Container(
//             width: screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5,
//             height: screenWidth < 800 ? 500 : 600,
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               children: [
//                 // ✅ العنوان والخط
//                 Column(
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: ConstColors.darkBlue,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Container(height: 2, color: ConstColors.darkBlue),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
//
//                 // ✅ المحتوى المتغير
//                 Expanded(
//                   child: ListView(
//                     children: contentWidgets,
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // ✅ الأزرار
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     customButton(
//                       textColor: Colors.white,
//                       iconColor: Colors.white,
//                       text: "تجاهل",
//                       color: ConstColors.orange,
//                       onPressed: () => Navigator.pop(context),
//                       icon: Icons.undo,
//                     ),
//                     customButton(
//                       textColor: Colors.white,
//                       iconColor: Colors.white,
//                       text: "تأكيد",
//                       color: ConstColors.orange,
//                       onPressed: onConfirm,
//                       icon: Icons.check,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     },
//   );
// }
// void showCustomDialog({
//   required BuildContext context,
//   required String title,
//   required List<Widget> contentWidgets,
//   required String primaryButtonText,
//   required IconData primaryButtonIcon,
//   required VoidCallback primaryButtonAction,
//   required String secondaryButtonText,
//   required IconData secondaryButtonIcon,
//   required VoidCallback secondaryButtonAction,
// }) {
//   final screenWidth = MediaQuery.of(context).size.width;
//
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return Dialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         backgroundColor: ConstColors.gray,
//         child: Directionality(
//           textDirection: TextDirection.rtl,
//           child: Container(
//             width: screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5,
//             height: screenWidth < 800 ? 500 : 600,
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               children: [
//                 // ✅ العنوان والخط
//                 Center(
//                   child: Column(
//                     children: [
//                       Text(
//                         title,
//                         style: const TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: ConstColors.darkBlue,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Container(height: 2, color: ConstColors.darkBlue,
//                         margin: EdgeInsets.symmetric(horizontal: 10),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//
//                 // ✅ المحتوى المتغير
//                 Expanded(
//                   child: ListView(
//                     children: contentWidgets,
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // ✅ زرين مخصصين
//                 Padding(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: screenWidth * 0.07,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       customButton(
//                         textColor: Colors.white,
//                         iconColor: Colors.white,
//                         text: secondaryButtonText,
//                         icon: secondaryButtonIcon,
//                         color: ConstColors.orange,
//                         onPressed: secondaryButtonAction,
//                       ),
//                       customButton(
//                         textColor: Colors.white,
//                         iconColor: Colors.white,
//                         text: primaryButtonText,
//                         icon: primaryButtonIcon,
//                         color: ConstColors.orange,
//                         onPressed: primaryButtonAction,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     },
//   );
// }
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


  // 🆕 وسيطين للحجم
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

                      // ✅ الأزرار
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     customButton(
                      //       textColor: Colors.white,
                      //       iconColor: Colors.white,
                      //       text: secondaryButtonText,
                      //       color: ConstColors.orange,
                      //       onPressed: secondaryButtonAction!,
                      //       icon: secondaryButtonIcon,
                      //     ),
                      //     customButton(
                      //       textColor: Colors.white,
                      //       iconColor: Colors.white,
                      //       text: primaryButtonText,
                      //       color: ConstColors.orange,
                      //       onPressed: primaryButtonAction,
                      //       icon: primaryButtonIcon,
                      //     ),
                      //   ],
                      // ),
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
// // Widget infoDropdown({
// //   required String label,
// //   required String selectedValue,
// //   required List<String> options,
// //   required void Function(String?) onChanged,
// // }) {
// //   return Column(
// //     crossAxisAlignment: CrossAxisAlignment.start,
// //     children: [
// //       Text(label, style: const TextStyle(fontSize: 16)),
// //       const SizedBox(height: 6),
// //       Container(
// //         padding: const EdgeInsets.symmetric(horizontal: 12),
// //         decoration: BoxDecoration(
// //           color: ConstColors.white,
// //           border: Border.all(color: ConstColors.darkBlue),
// //           borderRadius: BorderRadius.circular(8),
// //         ),
// //         child: DropdownButtonHideUnderline(
// //           child: DropdownButton<String>(
// //             value: selectedValue,
// //             isExpanded: true,
// //             icon: const Icon(Icons.arrow_drop_down),
// //             style: const TextStyle(fontSize: 16, color: Colors.black),
// //             items: options.map((String item) {
// //               return DropdownMenuItem<String>(
// //                 value: item,
// //                 child: Text(item),
// //               );
// //             }).toList(),
// //             onChanged: onChanged,
// //           ),
// //         ),
// //       ),
// //       const SizedBox(height: 20),
// //     ],
// //   );
// // }
// Widget infoDropdown({
//   required String label,
//   required String? selectedValue,
//   required List<String> options,
//   required void Function(String?) onChanged,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(label, style: const TextStyle(fontSize: 16)),
//       const SizedBox(height: 6),
//       Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12),
//         decoration: BoxDecoration(
//           color: ConstColors.white,
//           border: Border.all(color: ConstColors.darkBlue),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: DropdownButtonHideUnderline(
//           child: DropdownButton<String>(
//             value: selectedValue!.isNotEmpty ? selectedValue : null,
//             hint: Text("اختر $label", style: const TextStyle(color: Colors.grey)),
//             isExpanded: true,
//             icon: const Icon(Icons.arrow_drop_down),
//             style: const TextStyle(fontSize: 16, color: Colors.black),
//             items: options.map((String item) {
//               return DropdownMenuItem<String>(
//                 value: item,
//                 child: Text(item),
//               );
//             }).toList(),
//             onChanged: onChanged,
//           ),
//         ),
//       ),
//       const SizedBox(height: 20),
//     ],
//   );
// }
Widget infoDropdownFormField({
  required String label,
  required List<String> options,
  required String? selectedValue,
  required void Function(String?) onChanged,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 16)),
      const SizedBox(height: 6),
      DropdownButtonFormField<String>(
        value: selectedValue,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          filled: true,
          fillColor: ConstColors.white,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: ConstColors.darkBlue),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: ConstColors.darkBlue, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        hint: Text("اختر $label", style: const TextStyle(color: Colors.grey)),
        isExpanded: true,
        items: options.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "يرجى اختيار $label";
          }
          return null;
        },
      ),
      const SizedBox(height: 20),
    ],
  );
}
Widget inputFormFieldWithIcon({
  required String label,
  required TextEditingController controller,
  required IconData icon,
  String? hint,
  String? Function(String?)? validator,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 16)),
      const SizedBox(height: 6),
      TextFormField(
        controller: controller,
        textDirection: TextDirection.rtl,
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          hintTextDirection: TextDirection.rtl,
          prefixIcon: Icon(icon, color: ConstColors.darkBlue),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          filled: true,
          fillColor: ConstColors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: ConstColors.darkBlue),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: ConstColors.darkBlue, width: 2),
          ),
        ),
      ),
      const SizedBox(height: 20),
    ],
  );
}
// Widget yesNoSelector({
//   required String label,
//   required String selectedValue, // "نعم" أو "لا"
//   required Function(String) onChanged,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(label, style: const TextStyle(fontSize: 16)),
//       const SizedBox(height: 6),
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: ["نعم", "لا"].map((option) {
//           final isSelected = selectedValue == option;
//           return GestureDetector(
//             onTap: () => onChanged(option),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//               decoration: BoxDecoration(
//                 color: isSelected ? ConstColors.darkBlue : Colors.white,
//                 borderRadius: BorderRadius.circular(6),
//                 border: Border.all(color: ConstColors.darkBlue),
//               ),
//               child: Row(
//                 children: [
//                   Text(
//                     option,
//                     style: TextStyle(
//                       color: isSelected ? Colors.white : ConstColors.darkBlue,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   if (isSelected) ...[
//                     const SizedBox(width: 6),
//                     const Icon(Icons.check, size: 16, color: Colors.green),
//                   ],
//                 ],
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//       const SizedBox(height: 20),
//     ],
//   );
// }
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


void showVolunteerSelectionDialog({
  required BuildContext context,
  required List<String> allVolunteers,
  required Function(List<String>) onSelected,
}) {
  List<String> selectedVolunteers = [];
  TextEditingController searchController = TextEditingController();
  bool allSelected = false;

  final double screenWidth = MediaQuery.of(context).size.width;

  showDialog(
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
                return Column(
                  children: [
                    // ✅ العنوان
                    Column(
                      children: [
                        const Text(
                          " اختر متطوعين لإنجاز المهمة",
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
                                selectedVolunteers.clear();
                              } else {
                                selectedVolunteers = List.from(allVolunteers);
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
                        children: allVolunteers.map((volunteer) {
                          return CheckboxListTile(
                            value: selectedVolunteers.contains(volunteer),
                            onChanged: (val) {
                              setState(() {
                                if (val == true) {
                                  selectedVolunteers.add(volunteer);
                                } else {
                                  selectedVolunteers.remove(volunteer);
                                }
                              });
                            },
                            title: Text(volunteer),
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
                          text: "تجاهل",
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
                            onSelected(selectedVolunteers);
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
