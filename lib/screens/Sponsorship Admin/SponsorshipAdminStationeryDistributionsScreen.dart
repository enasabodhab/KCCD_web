
import 'package:flutter/material.dart';

import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';

class SponsorshipAdminStationeryDistributionsScreen extends StatelessWidget {

  final List<Map<String, String>> stores=[
    {
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الأول',
      'chek':'تم'

    },{
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الرابع',
      'chek':'k'

    },{
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الأول',
      'chek':'h'

    },
    {
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الأول',
      'chek':'تم'

    },{
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الرابع',
      'chek':'k'

    },{
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الأول',
      'chek':'h'

    }, {
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الأول',
      'chek':'تم'

    },{
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الرابع',
      'chek':'k'

    },{
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الأول',
      'chek':'h'

    }, {
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الأول',
      'chek':'تم'

    },{
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الرابع',
      'chek':'k'

    },{
      "name": "أحمد",
      "type": "أبناء شهداء",
      "gender": "داخلية",
      'age':'الأول',
      'chek':'h'

    },
  ];

  SponsorshipAdminStationeryDistributionsScreen({super.key});
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('توزيعات القرطاسية'),
            automaticallyImplyLeading: false,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: buildSearchField(
                  controller: searchController,
                  onChanged: (value) {
                  },
                ),
              ),
              Expanded(
                child:  Stack(
                  children: [

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          children: [
                            // _buildTableHeader(),
                            buildCustomTableHeader(
                              [
                                CustomTableCell(text: ConstStrings.NameOfBeneficiary ,
                                  textColor: ConstColors.darkBlue,),
                                CustomTableCell(text:ConstStrings.Classification,
                                  textColor: ConstColors.darkBlue,),
                                CustomTableCell(text: ConstStrings.Type_of_sponsorship,
                                  textColor: ConstColors.darkBlue,),
                                CustomTableCell(text: ConstStrings.TheClass,
                                  textColor: ConstColors.darkBlue,),

                                CustomTableCell(text: ConstStrings.DeliveryStatus,
                                  textColor: ConstColors.darkBlue,),
                                // CustomTableCell(text:ConstStrings.DeliveryStatus, isIcon: true), // للحذف
                              ],
                            ),
                            const SizedBox(height: 4),
                            SizedBox(
                              width: 1002,
                              height: screenHeight *0.7,
                              child: ListView.builder(
                                itemCount: stores.length,
                                itemBuilder: (context, index) {
                                  final store = stores[index];

                                  return buildCustomTableRow(
                                    cells: [
                                      CustomTableCell(text: store['name'] ?? ""),
                                      CustomTableCell(text: store['type'] ?? ""),
                                      CustomTableCell(text: store['gender'] ?? ""),
                                      CustomTableCell(text: store['age'] ?? ""),
                                      // CustomTableCell(text: store['address'] ?? ""),
                                      CustomTableCell(
                                          child:Center(
                                            child:
                                            store['chek']=='تم'?
                                            Icon(
                                              Icons.check_circle_outline_sharp,
                                              color: Colors.green,
                                              size: 25,
                                            ):Icon(
                                              Icons.cancel_outlined,
                                              color: Colors.red,
                                              size: 25,
                                            ),
                                          )
                                      ),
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
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }




}
