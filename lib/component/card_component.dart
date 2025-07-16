import 'package:flutter/material.dart';

import '../constant/colors.dart';
Widget buildCustomCard({Widget? child, IconData? icon, double iconSize = 40}) {
  return Card(
    margin: const EdgeInsets.all(2),
    child: Padding(
      padding: const EdgeInsets.all(5),
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 6,
              width: double.infinity,
              decoration: BoxDecoration(
                color: ConstColors.orange,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Center(
                child: Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: Icon(
                      icon,
                      color: ConstColors.darkBlue,
                      size: iconSize,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SingleChildScrollView(
                  child: child ?? const SizedBox(),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget buildCardWithOutIcon({required Widget child}) {
  return Card(
    margin: EdgeInsets.all(2),
    child: Padding(
      padding: EdgeInsets.all(5),
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 6,
              width: double.infinity,
              decoration: BoxDecoration(
                color: ConstColors.orange,
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
            ),


            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SingleChildScrollView(
                  child: child,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget buildCardInformation(String title, List<Widget> children) {
  return Card(
    shadowColor: Colors.black,
    elevation: 2,
    color:  Colors.grey.shade200,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          if (title.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(
                  bottom: 15
              ),
              child: Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color:ConstColors.darkBlue,
                  ),
                ),
              ),
            ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    ),
  );
}

Widget infoRowDouble(

    IconData? icon1, String? label1, String? value1,
    IconData? icon2, String? label2, String? value2,
    BuildContext context,
    ) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ✅ العمود الأول
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon1, size: 20, color:ConstColors.darkBlue),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      label1!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                value1!,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ],
          ),
        ),

        const SizedBox(width: 32), // ✅ مسافة ثابتة بين العمودين

        // ✅ العمود الثاني
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon2, size: 20, color: ConstColors.darkBlue),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      label2!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                value2!,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget infoRow(

    IconData? icon1, String? label1, String? value1,
    BuildContext context,
    ) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon1, size: 20, color:ConstColors.darkBlue),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      label1!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                value1!,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ],
          ),
        ),


      ],
    ),
  );
}

Widget buildInfoCard({
  required String title,
  required IconData icon,
  required List<Widget> children,
}) {
  return Card(
    elevation: 4,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: ConstColors.orange),
              const SizedBox(width: 8),
              Expanded(  // أو Flexible بدل Expanded
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ConstColors.darkBlue,
                  ),
                  overflow: TextOverflow.ellipsis,  // لمنع الانفجار لو النص طويل
                ),
              ),
            ],
          ),

          const Divider(height: 20),
          ...children,
        ],
      ),
    ),
  );
}

// Widget buildInfoRow(IconData icon, String label, String value) {
//   return Padding(
//     padding: const EdgeInsets.only(bottom: 12),
//     child: Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, size: 20, color: ConstColors.darkBlue),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.grey,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 value,
//                 style: const TextStyle(fontSize: 15),
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }
Widget buildInfoRow(IconData icon, String label, String value) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: ConstColors.darkBlue),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(fontSize: 15),
                softWrap: true,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
Widget buildInfoItem({
  required IconData icon,
  required String label,
  required String value,
}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, color: ConstColors.orange, size: 20),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style:TextStyle(
                color: ConstColors.darkBlue,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style:TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
Widget buildStatusCard({
  required String label,
  required int count,
  required Color color,
  required IconData icon,
  required double width,
}) {
  return Container(
    width: width,
    decoration: BoxDecoration(
      color: color.withOpacity(0.15),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: color.withOpacity(0.6)),
    ),
    padding: const EdgeInsets.all(12),
    child: Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "$count متطوع",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

