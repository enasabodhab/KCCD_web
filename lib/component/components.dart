
import 'package:flutter/material.dart';

import '../constant/colors.dart';
//بطاقة افتراضية
Widget buildCustomCard({required Widget child,required IconData icon}) {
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

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Center(
                child:
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
                      child: FittedBox(
                        fit: BoxFit.cover,
                        child: Icon(
                                 icon ,
                          color:ConstColors.darkBlue ,
                        ),
                      ),
                    )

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
          value: value,
          hint: Text(
            hint,
            // style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 13, fontWeight: FontWeight.w500),

            style: TextStyle(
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
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black, // لون عناصر القائمة (مش الزر)
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
          isExpanded: false,
          style: TextStyle(
            fontSize: 20,
           color: hasValue ? Colors.white : ConstColors.darkBlue , // ✅ النص داخل الزر
            fontWeight: FontWeight.w500,
          ),
        ),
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

//حقل البحث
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
Widget buildTextField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  bool obscure = false,
  Widget? suffixIcon,
  String? Function(String?)? validator,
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
void Navigat_To(context, Widget)=> Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => Widget,
  ),
);

void showCustomDialog({
  required BuildContext context,
  required String title,

  required List<Map<String, dynamic>> fields1, // {'label': String, 'value': String}
  required List<Map<String, dynamic>> fields2, // {'label': String, 'value': String}

  required List<String> allCategories,
  required List<String> selectedCategories,
  required Function(List<String>) onCategoriesSelected,

  required VoidCallback onPressed,

}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          double dialogWidth = MediaQuery.of(context).size.width * 0.4;
          double dialogHeight = MediaQuery.of(context).size.height * 0.6;

          if (MediaQuery.of(context).size.width < 600) {
            dialogWidth = MediaQuery.of(context).size.width * 0.8;
            dialogHeight = MediaQuery.of(context).size.height * 0.7;
          }

          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            backgroundColor: ConstColors.gray,
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Container(
                width: dialogWidth,
                height: dialogHeight,

                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Center(
                      child: Column(
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: ConstColors.darkBlue,
                            ),
                          ),
                          SizedBox(height: 4),
                          Container(
                            height: 2,
                            color: ConstColors.darkBlue,
                            margin: EdgeInsets.symmetric(horizontal: 10),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var field in fields1) ...[
                              Text(field['label'], style: TextStyle(fontSize: 16)),
                              SizedBox(height: 6),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                                decoration: BoxDecoration(
                                  color: ConstColors.white,
                                  border: Border.all(color:ConstColors.darkBlue),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(child: Text(field['value'], style: TextStyle(fontSize: 16))),
                              ),
                              SizedBox(height: 20),
                            ],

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
                                          title: Text("اختر التصنيفات"),
                                          content: SingleChildScrollView(
                                            child: Column(
                                              children: allCategories.map((category) {
                                                return CheckboxListTile(
                                                  value: tempSelected.contains(category),
                                                  title: Text(category),
                                                  onChanged: (checked) {
                                                    setStateDialog(() {
                                                      if (checked == true) {
                                                        tempSelected.add(category);
                                                      } else {
                                                        tempSelected.remove(category);
                                                      }
                                                    });
                                                  },
                                                );
                                              }).toList(),
                                            ),
                                          ),
                                          actions: [
                                            customButton(
                                              text: "تأكيد",
                                              color: ConstColors.orange,
                                              onPressed:()=>Navigator.pop(context, tempSelected),
                                            ),
                                            TextButton(
                                              onPressed: () => Navigator.pop(context, null),
                                              child: Text("إلغاء"),
                                            ),
                                            // ElevatedButton(
                                            //   onPressed: () => Navigator.pop(context, tempSelected),
                                            //   child: Text("تأكيد"),
                                            // ),

                                          ],
                                        );
                                      },
                                    );
                                  },
                                );

                                if (result != null) {
                                  setState(() {
                                    selectedCategories.clear();
                                    selectedCategories.addAll(result);
                                    onCategoriesSelected(result);
                                  });
                                }
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                                decoration: BoxDecoration(
                                  color: ConstColors.white,
                                  border: Border.all(color: ConstColors.darkBlue),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  selectedCategories.isEmpty
                                      ? "اختر"
                                      : "تم اختيار ${selectedCategories.length} تصنيفات ",
                                  style: TextStyle(fontSize: 16, color: Colors.black87),
                                ),
                              ),
                            ),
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

                            for (var field in fields2) ...[
                              Text(field['label'], style: TextStyle(fontSize: 16)),
                              SizedBox(height: 6),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                                decoration: BoxDecoration(
                                  color: ConstColors.white,
                                  border: Border.all(color: ConstColors.darkBlue),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(child: Text(field['value'], style: TextStyle(fontSize: 16))),
                              ),
                              SizedBox(height: 20),
                            ],
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Padding(

                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          customButton(
                              text: "تجاهل",
                              color: ConstColors.orange,
                            onPressed: () => Navigator.pop(context),
                          ),
                          customButton(
                            text: "تأكيد",
                            color: ConstColors.orange,
                            onPressed:onPressed
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
Widget customButton({
  required String text,
  required Color color,
  required VoidCallback onPressed,
}) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: color, // لون الزر
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    onPressed: onPressed, // الوظيفة عند النقر قابلة للتعديل
    child: Text(text, style: TextStyle(color: Colors.white)), // النص قابل للتعديل
  );
}

Widget buildSOSCard({required Widget child}) {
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

            // Padding(
            //   padding: const EdgeInsets.symmetric(vertical: 10.0),
            //   child: Center(
            //       child:
            //       Container(
            //         height: 60,
            //         width: 60,
            //         decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
            //         child: FittedBox(
            //           fit: BoxFit.cover,
            //           child: Icon(
            //             icon ,
            //             color:ConstColors.darkBlue ,
            //           ),
            //         ),
            //       )
            //
            //   ),
            // ),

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
