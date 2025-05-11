import 'package:flutter/material.dart';

import '../../component/components.dart';
import '../../constant/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../loginScreen.dart';

class SOS_Screen extends StatefulWidget {
  @override
  State<SOS_Screen> createState() => _SOS_ScreenState();
}

class _SOS_ScreenState extends State<SOS_Screen> {
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = 2;

    if (screenWidth >= 1200) {
      crossAxisCount = 4;
    } else if (screenWidth >= 800) {
      crossAxisCount = 3;
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [

          buildSearchField(
            controller: searchController,
            onChanged: (value) {
            },
          ),


          SizedBox(height: 20),


          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1, // نسبة العرض إلى الارتفاع
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    buildSOSCard(

                      child: Padding(
                        padding: const EdgeInsets.only(
                          top: 50
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            labeledText("اسم المعيل", "محمد أحمد"),
                            SizedBox(height: 10,),
                            labeledText("عدد الأطفال", "3"),
                            SizedBox(height: 10,),

                            labeledText("التصنيف", "أولوية"),
                            SizedBox(height: 10,),

                            labeledText("الرصيد الإجمالي", "500 ل.س"),
                            SizedBox(height: 10,),

                          ],
                        ),
                      ),

                    )

                        .animate()
                        .fade(delay: (100 * index).ms, duration: 300.ms)
                        .scale(begin: Offset(0.95, 0.95)),
                    Positioned(
                      bottom: 25,
                      left: 30,
                      child: TextButton(
                        onPressed: () {},
                        child: Text("تفاصيل",
                          // style: TextStyle(color:ConstColors.orange),
                        ),
                      ),
                    )
                  ],
                );
              },
            ),
          ),

        ],
      ),
    );


  }





}
