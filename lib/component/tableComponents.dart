import 'package:flutter/material.dart';
import 'package:kccd_web/constant/colors.dart';

/// جدول أطفال عام وقابل لإعادة الاستخدام
Widget buildDynamicChildrenTable({
  required List<Widget> headers,
  required List<Widget> Function(Map<String, String>) rowBuilder,
  required List<Map<String, String>> data,
}) {
  return SingleChildScrollView(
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


Widget buildCustomTableHeader(List<Widget> headers) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: Colors.teal.shade100),
    ),
    child: Row(children: headers),
  );
}
Widget buildCustomTableRow({
  required List<Widget> cells,
}) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: Colors.teal.shade100),
    ),
    child: Row(children: cells),
  );
}
class CustomTableCell extends StatelessWidget {
  final String? text;
  final Color? textColor;

  final Widget? child;
  final bool isIcon;

  const CustomTableCell({
    this.text,
    this.child,
    this.textColor,
    this.isIcon = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isIcon ? 60 : 200,
      padding: const EdgeInsets.all(12),
      alignment: Alignment.center,
      child: child ??
          Text(
            text ?? "",
            style:  TextStyle(fontSize: 14,
            color: textColor ?? Colors.black ,

            ),
          ),
    );
  }
}
