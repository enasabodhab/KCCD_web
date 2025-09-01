import 'package:flutter/material.dart';
import 'package:kccd_web/constant/colors.dart';

/// جدول أطفال عام وقابل لإعادة الاستخدام
// Widget buildDynamicChildrenTable({
//   required List<Widget> headers,
//   required List<Widget> Function(Map<String, String>) rowBuilder,
//   required List<Map<String, String>> data,
// }) {
//   return SingleChildScrollView(
//     scrollDirection: Axis.horizontal,
//     child: Column(
//       children: [
//         //  الترويسة
//         Container(
//           padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
//           color: Colors.grey.shade200,
//           child: Row(
//             children: headers,
//           ),
//
//         ),
//
//         const SizedBox(height: 12),
//
//         //  الصفوف
//         Column(
//           children: data.map((row) {
//             return Container(
//               padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
//               margin: const EdgeInsets.only(bottom: 8),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: Border.all(color: Colors.grey.shade300),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Row(children: rowBuilder(row)),
//             );
//           }).toList(),
//         )
//       ],
//     ),
//   );
// }
Widget buildDynamicChildrenTable({
  required List<Widget> headers,
  required List<Widget> Function(Map<String, String>) rowBuilder,
  required List<Map<String, String>> data,
}) {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Column(
      children: [
        // الترويسة
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          color: Colors.grey.shade200,
          child: Row(
            children: headers,
          ),
        ),

        const SizedBox(height: 12),

        // الصفوف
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
              child: Row(
                children: rowBuilder(row),
              ),
            );
          }).toList(),
        )
      ],
    ),
  );
}
Widget headerCellForChildrenTable(String text, IconData icon, {double width = 170}) {
  return Container(
    width: width,
    child: Row(
      children: [
        Icon(icon, size: 16, color: ConstColors.orange),
        SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            style: TextStyle(fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}


Widget cellForChildrenTable(String text, {Color color = Colors.black, double width = 170}) {
  return Container(
    width: width,
    child: Text(
      text,
      style: TextStyle(color: color),
      overflow: TextOverflow.ellipsis,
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
    child:
    Row(children: cells),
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
// Widget inputFormField({
//   required String label,
//   required TextEditingController controller,
//   String? hint,
//   String? Function(String?)? validator,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(label, style: const TextStyle(fontSize: 16)),
//       const SizedBox(height: 6),
//       Container(
//         decoration: BoxDecoration(
//           color: ConstColors.white,
//           border: Border.all(color: ConstColors.darkBlue),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         padding: const EdgeInsets.symmetric(horizontal: 8),
//         child: TextFormField(
//           controller: controller,
//           validator: validator,
//           decoration: InputDecoration(
//             hintText: hint,
//             border: InputBorder.none,
//           ),
//         ),
//       ),
//       const SizedBox(height: 20),
//     ],
//   );
// }
//
//
//
// Widget buildInputRow(IconData icon, String label, Widget input) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 8.0),
//     child: Row(
//       children: [
//         Icon(icon, color: ConstColors.darkBlue),
//         const SizedBox(width: 8),
//         Expanded(child: Text(label)),
//         const SizedBox(width: 8),
//         Expanded(child: input),
//       ],
//     ),
//   );
// }
//
// Widget buildDropdownRow(IconData icon, String label, String currentValue, List<String> options, Function(String?) onChanged) {
//   return buildInputRow(
//     icon,
//     label,
//     DropdownButtonFormField<String>(
//       value: currentValue,
//       onChanged: onChanged,
//       items: options.map((opt) => DropdownMenuItem(value: opt, child: Text(opt))).toList(),
//       decoration: const InputDecoration(border: OutlineInputBorder()),
//     ),
//   );
// }
//
// Widget buildTextFieldRow(IconData icon, String label, String initialValue) {
//   return buildInputRow(
//     icon,
//     label,
//     TextFormField(
//       initialValue: initialValue,
//       decoration: const InputDecoration(border: OutlineInputBorder()),
//     ),
//   );
// }
