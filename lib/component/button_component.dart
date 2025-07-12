
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constant/colors.dart';

class FilterButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterButton({
    required this.text,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? ConstColors.darkBlue : Colors.grey[300],
        foregroundColor: isSelected ? Colors.white : Colors.black,
      ),
      child: Text(text),
    );
  }
}
//ازارا الفلترة
Widget buildFilterChip({
  required String label,
  required bool selected,
  required Function(bool) onSelected,
}) {
  return FilterChip(
    label: Text(label),
    selected: selected,
    onSelected: onSelected,
    backgroundColor: Colors.white,
    selectedColor: Colors.blue.shade100,
    shape: StadiumBorder(

      side: BorderSide(
        color: ConstColors.darkBlue,
        width: 1.5,
      ),

    ),
    labelStyle: TextStyle(
      color: selected ?ConstColors.darkBlue : Colors.black,
      fontWeight: FontWeight.w500,
    ),
  );
}



Widget buildSelectableButton({
  required String label,
  required bool isSelected,
  required VoidCallback onTap,
  context,
}) {
  return ElevatedButton(
    onPressed: onTap,
    style: ButtonStyle(
      backgroundColor: MaterialStateProperty.all(
          isSelected ? ConstColors.darkBlue : Colors.white),
      foregroundColor: MaterialStateProperty.all(
          isSelected ? Colors.white :ConstColors.darkBlue ),
      side: MaterialStateProperty.all(
          BorderSide(color:ConstColors.darkBlue , width: 1.5)),
      shape: MaterialStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      padding: MaterialStateProperty.all(
        EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      ),
    ),
    child: Text(

      label,
      style:
      // Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 13, fontWeight: FontWeight.w500),

      TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
    ),
  );
}

//زر الدروب داون
Widget buildCustomDropdown({
  required String? value,
  required List<String> items,
  required void Function(String?) onChanged,
  required String hint,
}) {
  final bool hasValue = value != null;

  return FittedBox(
    fit: BoxFit.scaleDown,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: hasValue ? ConstColors.darkBlue : Colors.white, // ✅ لون الخلفية حسب الحالة
        border: Border.all(color:ConstColors.darkBlue, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(

        child: DropdownButton<String>(
          dropdownColor: ConstColors.lightBloue,
          value: value,
          hint: Text(
            hint,
            // style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 13, fontWeight: FontWeight.w500),

            style:  GoogleFonts.cairo(
              fontSize: 20,
              color:ConstColors.darkBlue ,
              fontWeight: FontWeight.w500,
            ),


          ),
          items: items.map((item) {
            return DropdownMenuItem(

              value: item,
              child: Text(
                item,
                style:  GoogleFonts.cairo(
                    fontSize: 16,
                    color: Colors.white,//Colors.black, // لون عناصر القائمة (مش الزر)
                ),
              ),

            );
          }).toList(),

          onChanged: onChanged,
          isExpanded: false,
          style: GoogleFonts.cairo(
            fontSize: 20,
            color: hasValue ? Colors.white : ConstColors.darkBlue , // ✅ النص داخل الزر
            fontWeight: FontWeight.w500,
          ),

        ),
      ),
    ),
  );
}

Widget customButton({
   String? text,
  required Color color,
  required Color textColor,
  required Color iconColor,

  required VoidCallback onPressed,
   IconData? icon,
  // required Size size,
  // required double fontsize,



}) {
  // return ElevatedButton(
  //
  //   style: ElevatedButton.styleFrom(
  //     backgroundColor: color, // لون الزر
  //     // padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  //     fixedSize: size,
  //   ),
  //   onPressed: onPressed, // الوظيفة عند النقر قابلة للتعديل
  //   child: Text(text, style: TextStyle(color: Colors.white,
  //   fontSize: fontsize,
  //   )), // النص قابل للتعديل
  // );
  //
  return ElevatedButton.icon(

    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

      backgroundColor: color,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
    ),
    onPressed: onPressed,
    icon:  Icon(icon, color: iconColor),
    label:  Center(child: Text(text!, style: TextStyle(color:textColor,
    fontWeight: FontWeight.bold))),
  );
}

