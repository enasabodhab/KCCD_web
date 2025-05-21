
import 'package:flutter/material.dart';

import '../constant/colors.dart';

Widget buildSidebarExpandableMenu({
  required String title,
  required IconData icon,
  required bool isExpanded,
  required bool isSidebarExpanded,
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
            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: item['onTap'],
                splashColor: ConstColors.lightBloue.withOpacity(0.3),
                highlightColor: ConstColors.lightBloue.withOpacity(0.1),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isNarrow = constraints.maxWidth < 200;

                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
                      child: isNarrow
                          ? Center(child: Icon(item['icon'], color: Colors.white, size: 20))
                          : Row(
                        children: [
                          Icon(item['icon'], color: Colors.white, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item['label'],
                              style: const TextStyle(color: Colors.white),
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
    ],
  );
}

Widget buildMenuItem({
  required String title,
  required int selectedIndex,
  required  int index,
  required IconData icon,
  required  VoidCallback onToggle,
}) {
  return LayoutBuilder(
    builder: (context, constraints) {
      final isNarrow = constraints.maxWidth < 100;

      return Material(
        color: selectedIndex == index ? ConstColors.darkBlue : Colors.transparent,
        child: InkWell(
          onTap: onToggle,
          splashColor: ConstColors.lightBloue.withOpacity(0.3),
          highlightColor: ConstColors.lightBloue.withOpacity(0.1),
          child: Container(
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
              ],
            ),
          ),
        ),
      );
    },
  );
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



