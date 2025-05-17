import 'package:flutter/material.dart';
import 'package:kccd_web/component/button_component.dart';

import '../constant/colors.dart';

void showCustomDialog({
  required BuildContext context,
  required String title,

  required List<Map<String, dynamic>> fields1, // {'label': String, 'value': String}
  required List<Map<String, dynamic>> fields2, // {'label': String, 'value': String}

  required List<String> allCategories,
  required List<String> selectedCategories,
  required Function(List<String>) onCategoriesSelected,

  required VoidCallback onPressed,
  // required double fontsize,
  // required Size size,


}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      final screenWidth = MediaQuery.of(context).size.width;
      final screenHeight = MediaQuery.of(context).size.height;
      return StatefulBuilder(
        builder: (context, setState) {
          double dialogWidth = MediaQuery.of(context).size.width * 0.5;
          double dialogHeight = MediaQuery.of(context).size.height * 0.6;

          if (MediaQuery.of(context).size.width < 800) {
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
                                              iconColor:  Colors.white,
                                              textColor:  Colors.white,
                                              // size:Size(screenWidth * 0.06,screenHeight * 0.06),
                                              // fontsize:  screenWidth * 0.009,
                                              text: "تأكيد",
                                              color: ConstColors.orange,
                                              onPressed:()=>Navigator.pop(context, tempSelected),
                                              icon: Icons.check,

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

                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.07,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          customButton(
                            textColor:  Colors.white,
                            iconColor:  Colors.white,
                            // size:Size(screenWidth * 0.06,screenHeight * 0.06),
                            // fontsize:  screenWidth * 0.009,
                            text: "تجاهل",
                            color: ConstColors.orange,
                            onPressed: () => Navigator.pop(context),
                            icon: Icons.undo,
                          ),
                          customButton(
                            iconColor:  Colors.white,
                              textColor:  Colors.white,
                              // size:Size(screenWidth * 0.06,screenHeight * 0.06),
                              // fontsize:  screenWidth * 0.009,
                              text: "تأكيد",
                              color: ConstColors.orange,
                              onPressed:onPressed,
                            icon: Icons.check,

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
