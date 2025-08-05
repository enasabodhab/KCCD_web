
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constant/colors.dart';
import 'button_component.dart';

Widget buildSidebarExpandableMenu({
  required String title,
  required IconData icon,
  required bool isExpanded,
  required bool isSidebarExpanded,
  required int selectedIndex, // أضيفي هذا البارامتر

  required VoidCallback onToggle,
  required List<Map<String, dynamic>> subItems,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onToggle,
          splashColor: ConstColors.lightBloue.withOpacity(0.3),
          highlightColor: ConstColors.lightBloue.withOpacity(0.1),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 200;

              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: isNarrow
                    ? Center(child: Icon(icon, color: Colors.white))
                    : Row(
                  children: [
                    Icon(icon, color: Colors.white),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(
                      isExpanded ? Icons.expand_less : Icons.expand_more,
                      color: Colors.white,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
// ✅ العناصر الفرعية
      if (isExpanded)
        Column(
          children: subItems.map((item) {
            final isSelected = selectedIndex == item['index']; // تأكد من وجود index في subItems
            return Material(
              color: isSelected
                  ? ConstColors.lightBloue.withOpacity(0.3)
                  : Colors.transparent,
              child: InkWell(
                onTap: item['onTap'],
                splashColor: ConstColors.lightBloue.withOpacity(0.3),
                highlightColor: ConstColors.lightBloue.withOpacity(0.1),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isNarrow = constraints.maxWidth < 200;
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
                      decoration: BoxDecoration(
                        border: isSelected
                            ? Border(
                          left: BorderSide(
                            color: Colors.white,
                            width: 5,
                          ),
                        )
                            : null,
                      ),
                      child: isNarrow
                          ? Center(child: Icon(item['icon'], color: Colors.white, size: 20))
                          : Row(
                        children: [
                          Icon(item['icon'], color: Colors.white, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item['label'],
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            );
          }).toList(),
        ),
      // // ✅ العناصر الفرعية
      // if (isExpanded)
      //   Column(
      //     children: subItems.map((item) {
      //       return Material(
      //         color: Colors.transparent,
      //         child: InkWell(
      //           onTap: item['onTap'],
      //           splashColor: ConstColors.lightBloue.withOpacity(0.3),
      //           highlightColor: ConstColors.lightBloue.withOpacity(0.1),
      //           child: LayoutBuilder(
      //             builder: (context, constraints) {
      //               final isNarrow = constraints.maxWidth < 200;
      //
      //               return Container(
      //                 padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
      //                 child: isNarrow
      //                     ? Center(child: Icon(item['icon'], color: Colors.white, size: 20))
      //                     : Row(
      //                   children: [
      //                     Icon(item['icon'], color: Colors.white, size: 20),
      //                     const SizedBox(width: 12),
      //                     Expanded(
      //                       child: Text(
      //                         item['label'],
      //                         style: const TextStyle(color: Colors.white),
      //                         overflow: TextOverflow.ellipsis,
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               );
      //             },
      //           ),
      //         ),
      //       );
      //     }).toList(),
      //   ),
    ],
  );
}

// Widget buildMenuItem({
//   required String title,
//   required int selectedIndex,
//   required  int index,
//   required IconData icon,
//   required  VoidCallback onToggle,
// }) {
//   return LayoutBuilder(
//     builder: (context, constraints) {
//       final isNarrow = constraints.maxWidth < 100;
//
//       return Material(
//         color: selectedIndex == index ? ConstColors.darkBlue : Colors.transparent,
//         child: InkWell(
//           onTap: onToggle,
//           splashColor: ConstColors.lightBloue.withOpacity(0.3),
//           highlightColor: ConstColors.lightBloue.withOpacity(0.1),
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//             child: isNarrow
//                 ? Center(child: Icon(icon, color: Colors.white))
//                 : Row(
//               children: [
//                 Icon(icon, color: Colors.white),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Text(
//                     title,
//                     style: const TextStyle(color: Colors.white),
//                     overflow: TextOverflow.ellipsis,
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
Widget buildMenuItem({
  required String title,
  required int selectedIndex,
  required int index,
  required IconData icon,
  required VoidCallback onToggle,
}) {
  return LayoutBuilder(
    builder: (context, constraints) {
      final isNarrow = constraints.maxWidth < 100;

      return Material(
        color: selectedIndex == index
            ? ConstColors.lightBloue.withOpacity(0.3)
            : Colors.transparent,
        child: InkWell(
          onTap: onToggle,
          splashColor: ConstColors.lightBloue.withOpacity(0.3),
          highlightColor: ConstColors.lightBloue.withOpacity(0.1),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              border: selectedIndex == index
                  ? Border(
                left: BorderSide(
                  color: Colors.white,
                  width: 5,
                ),
              )
                  : null,
            ),
            child: isNarrow
                ? Center(child: Icon(icon, color: Colors.white))
                : Row(
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: selectedIndex == index
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
void showTopLeftSnackbar(BuildContext context, String message, {bool isError = false}) {
  final overlay = Overlay.of(context);
  late OverlayEntry overlayEntry;

  overlayEntry = OverlayEntry(
    builder: (context) => Positioned(
      top: 40,
      left: 20,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,  // الخلفية بيضاء
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isError ? Icons.error : Icons.check_circle,
                color: isError ?Colors.red: ConstColors.darkBlue,  // لون الأيقونة أزرق داكن
                size: 20,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  message,
                  style: GoogleFonts.cairo(
                    color: isError ?Colors.red:ConstColors.darkBlue,  // لون النص أزرق داكن
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => overlayEntry.remove(),
                child: Icon(Icons.close, color:isError ?Colors.red: ConstColors.darkBlue, size: 20),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  overlay?.insert(overlayEntry);

  Future.delayed(const Duration(seconds: 4)).then((_) {
    overlayEntry.remove();
  });
}



Widget buildSearchField({
  required TextEditingController controller,
  String hintText = 'بحث ...',
  void Function(String)? onChanged,
}) {
  return TextField(
    controller: controller,
    onChanged: onChanged,
    decoration: InputDecoration(
      hintText: hintText,
      prefixIcon: Icon(Icons.search),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}


Widget buildTextField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  bool obscure = false,
  Widget? suffixIcon,
  String? Function(String?)? validator, required TextAlign textAlign,
}) {
  return TextFormField(
    controller: controller,
    obscureText: obscure,
    validator: validator,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.grey),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.grey[200],
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}




//للنص الذي يحتوي على عنوان وبجانبه نص
Widget labeledText(String label, String value,
    {Color labelColor = Colors.black,
      Color valueColor = Colors.black87,
      double fontSize = 14,
      FontWeight labelWeight = FontWeight.bold}) {
  return Text.rich(
    TextSpan(
      children: [
        TextSpan(
          text: '$label: ',
          style: TextStyle(
            color: labelColor,
            fontWeight: labelWeight,
            fontSize: fontSize,
          ),
        ),
        TextSpan(
          text: value,
          style: TextStyle(
            color: valueColor,
            fontSize: fontSize,
          ),
        ),
      ],
    ),
  );
}





void Navigat_To(context, Widget)=> Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => Widget,
  ),
);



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

Widget buildTextFormField({
  required TextEditingController controller,
  required String label,
  TextInputType? keyboardType,
  bool obscureText = false,
  bool isPasswordVisible = false,
  VoidCallback? onTogglePasswordVisibility,
  IconData? prefixIcon,

}) {
  // IconData? prefixIcon;
  if (label == 'البريد الإلكتروني') {
    prefixIcon = Icons.email_outlined;
  } else if (label == 'كلمة المرور') {
    prefixIcon = Icons.lock_outline;
  } else if (label == 'الاسم الكامل') {
    prefixIcon = Icons.person_outline;
  }

  return TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    obscureText: label == 'كلمة المرور' ? !isPasswordVisible : obscureText,
    style: const TextStyle(
      color: Colors.black,
      fontSize: 14,
    ),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return 'الرجاء إدخال $label';
      }
      if (label == 'البريد الإلكتروني' &&
          !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
        return 'الرجاء إدخال بريد إلكتروني صحيح';
      }
      return null;
    },
    decoration: InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.cairo(fontSize: 13),
      prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
      suffixIcon: label == 'كلمة المرور'
          ? IconButton(
        icon: Icon(
          isPasswordVisible ? Icons.visibility : Icons.visibility_off,
          color: Colors.grey,
        ),
        onPressed: onTogglePasswordVisibility,
      )
          : null,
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
    ),

  );
}
Widget buildDropdownField({
  required String label,
  required List<String> items,
  required String? selectedValue,
  required Function(String?) onChanged,
  IconData? prefixIcon,
}) {
  if (label == 'الجنس') {
    prefixIcon = Icons.person_outline;
  } else if (label == 'نوع الكفالة') {
    prefixIcon = Icons.volunteer_activism_outlined;
  }

  return DropdownButtonFormField<String>(
    value: selectedValue,
    decoration: InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.cairo(fontSize: 13),
      prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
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
    ),
    style: const TextStyle(
      color: Colors.black,
      fontSize: 14,
    ),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return 'الرجاء اختيار $label';
      }
      return null;
    },
    items: items.map((item) {
      return DropdownMenuItem<String>(
        value: item,
        child: Text(item, style: GoogleFonts.cairo(fontSize: 14)),
      );
    }).toList(),
    onChanged: onChanged,
  );
}


Widget programSelectorField({
  required BuildContext context,
  required String? selectedProgram,
  required TextEditingController controller,
  required List<String> allPrograms,
  required Function(String) onProgramSelected,
}) {
  return GestureDetector(
    onTap: () async {
      String? tempSelected = selectedProgram;

      final result = await showDialog<String>(
        context: context,
        builder: (context) {
          return StatefulBuilder(
            builder: (context, setStateDialog) {
              return Directionality(
                textDirection: TextDirection.rtl,
                child: AlertDialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  title: const Text(
                    "اختر البرنامج",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: allPrograms.map((program) {
                        return RadioListTile<String>(
                          value: program,
                          groupValue: tempSelected,
                          title: Text(program, style: const TextStyle(fontSize: 15)),
                          contentPadding: EdgeInsets.zero,
                          activeColor: Colors.green, // ✅ لون مميز للعنصر المختار
                          onChanged: (value) {
                            setStateDialog(() {
                              tempSelected = value;
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  actions: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () => Navigator.pop(context, null),
                            style: TextButton.styleFrom(
                              foregroundColor: ConstColors.darkBlue,
                            ),
                            child: const Text(
                              "إلغاء",
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                        const SizedBox(width: 15), // مسافة متساوية بين الزرين
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pop(context, tempSelected);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ConstColors.darkBlue,
                              foregroundColor: Colors.white, // ✅ يجعل الأيقونة والنص أبيض
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            icon: const Icon(Icons.check, color: Colors.white), // ✅ لون الأيقونة أبيض
                            label: const Text(
                              "تأكيد",
                              style: TextStyle(fontSize: 14, color: Colors.white), // ✅ لون النص أبيض
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],

                ),
              );
            },
          );
        },
      );

      if (result != null) {
        onProgramSelected(result);
      }
    },
    child: AbsorbPointer(
      child: TextFormField(
        controller: controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'يرجى اختيار اسم البرنامج';
          }
          return null;
        },
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 14,
        ),
        decoration: InputDecoration(
          labelText: 'اسم البرنامج',
          labelStyle: GoogleFonts.cairo(fontSize: 13),
          prefixIcon: const Icon(Icons.school_outlined, color: Colors.grey),
          suffixIcon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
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
        ),
      ),
    ),
  );
}

