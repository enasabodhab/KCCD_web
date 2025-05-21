
import 'package:flutter/material.dart';

import '../../component/button_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';

class SponsorshipAdminStationeryDistributionsScreen extends StatelessWidget {
  final List<Map<String, String>> elements =  List.generate(
    50,
        (index) => {
      "type": "حقيبة كبيرة",
      "number": "9",
      "actualPriceOfPiece": "87",
      "finalPrice": "87",
    },
  );
  final List<Map<String, String>> bags =  List.generate(
    50,
        (index) => {
      "class":"الاول",
      "NumberOfBags": "50",
      "price": "5000 ل.س",

    },
  );
  final List<Map<String, String>> bills =  List.generate(
    50,
        (index) => {


      "StoreName": "محل رقم ${index+1}",

      "NumberOfCoupons": "22",
      "valueOfCoupon": "500",
      "actualfinalvalue": "78",
      "amountpaid": "78",
      "Savings": "700",
    },
  );

  SponsorshipAdminStationeryDistributionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text(ConstStrings.TheStationery),
            automaticallyImplyLeading: false,
            actions: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Center(
                  child: Text(
                    ConstStrings.TotalNumberOfBags+": 300",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 300,
                child: TabBar(
                  labelColor: ConstColors.darkBlue,

                  indicatorColor: ConstColors.darkBlue,

                  dividerColor: Colors.white,
                  tabs: const [
                    Tab(text:ConstStrings.TheElements),
                    Tab(text:ConstStrings.bags),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    buildElementsTab(context),
                    buildBagsTab(context),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildElementsTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                children: [
                  // _buildTableHeader(),
                  buildCustomTableHeader(
                    [
                      CustomTableCell(text: ConstStrings.type ,
                        textColor: ConstColors.darkBlue,),
                      CustomTableCell(text:ConstStrings.TheNumber,
                        textColor: ConstColors.darkBlue,),
                      CustomTableCell(text: ConstStrings.actualPriceOfPiece,
                        textColor: ConstColors.darkBlue,

                       ),
                      CustomTableCell(text: ConstStrings.finalPrice,
                        textColor: ConstColors.darkBlue,),

                    ],
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: 802,
                    height: screenHeight *0.75,
                    child: ListView.builder(
                      itemCount: elements.length,
                      itemBuilder: (context, index) {
                        final element = elements[index];

                        return buildCustomTableRow(
                          cells: [
                            CustomTableCell(text: element['type'] ?? ""),
                           // IconButton(
                           //    icon: const Icon(Icons.add, color: Colors.blue),
                           //    onPressed: () {
                           //    },
                           //  ),
                            CustomTableCell(text: element['number'] ?? "",
                            ),
                            CustomTableCell(text: element['actualPriceOfPiece'] ?? "",),
                            CustomTableCell(text: element['finalPrice'] ?? ""),

                          ],
                        )
                        ;

                      },
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          child: customButton(
            textColor:  Colors.white,
            iconColor:  Colors.white,
            color: ConstColors.orange,
            onPressed: (){},
            text:ConstStrings.AddNewItem ,
            icon: Icons.add,
          ),

        ),
      ],
    );
  }
  Widget buildBagsTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                children: [
                  buildCustomTableHeader(
                    [
                      CustomTableCell(text: ConstStrings.TheClass ,
                        textColor: ConstColors.darkBlue,),
                      CustomTableCell(text:ConstStrings.NumberBfBags,
                        textColor: ConstColors.darkBlue,),
                      CustomTableCell(text: ConstStrings.Price,
                        textColor: ConstColors.darkBlue,),
                    ],
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: 602,
                    height: screenHeight *0.75,
                    child: ListView.builder(
                      itemCount: bags.length,
                      itemBuilder: (context, index) {
                        final bag  = bags[index];

                        return buildCustomTableRow(
                          cells: [
                            CustomTableCell(text: bag ['class'] ?? ""),
                            CustomTableCell(text: bag ['NumberOfBags'] ?? ""),
                            CustomTableCell(text: bag ['price'] ?? ""),

                          ],
                        )
                        ;

                      },
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          child: customButton(
            textColor:  Colors.white,
            iconColor:  Colors.white,
            color: ConstColors.orange,
            onPressed: (){},
            text:ConstStrings.PackingBag ,
            icon: Icons.add,
          ),

        ),
      ],
    );
  }


}
