import 'package:flutter/material.dart';
import 'package:kccd_web/constant/colors.dart';

/// جدول أطفال عام وقابل لإعادة الاستخدام
Widget buildDynamicChildrenTable({
  required List<Widget> headers,
  required List<Widget> Function(Map<String, String>) rowBuilder,
  required List<Map<String, String>> data,
}) {
  return Center(
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        children: [
          //  الترويسة
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            color: Colors.grey.shade200,
            child: Row(
              children: headers,
            ),

          ),

          const SizedBox(height: 12),

          //  الصفوف
          Column(
            children: data.map((row) {
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(children: rowBuilder(row)),
              );
            }).toList(),
          )
        ],
      ),
    ),
  );
}
Widget headerCellForChildrenTable(String text, IconData icon) {
  return Container(
    width: 180,

    child: Center(
      child: Row(
        children: [
          Icon(icon, size: 16,
          color: ConstColors.orange,),
          SizedBox(width: 4),
          Text(text, style: TextStyle(fontWeight: FontWeight.bold,
          color: ConstColors.darkBlue)),
        ],
      ),
    ),
  );
}


Widget cellForChildrenTable(String text, {Color color = Colors.black}) {
  return Container(
    width: 180,
    child: Text(
      text,
      style: TextStyle(color: color),
    ),
  );
}
