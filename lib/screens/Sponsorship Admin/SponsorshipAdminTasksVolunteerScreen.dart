
import 'package:flutter/material.dart';

import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import 'SponsorshipAdminTaskDetailsScreen.dart';

class SponsorshipAdminTasksVolunteerScreen extends StatelessWidget {
  final List<String> allPrograms = [
    "برنامج المتطوعين",
    "برنامج كفالة طالب علم فقير",
    "برنامج دورات الكبار",
    "برنامج دورات الصغار",
    "برنامج المكتبة",
  ];

  final List<Map<String, String>> stores =  List.generate(
    50,
        (index) => {
      "name": "توجيه دورة  ",
      // "type": "لباس",
      "gender": "تسجيل حضور الطلاب الموجودين بالقاعات",
      // "age": "كل الأعمار",
      // "address": "الشارع العام",
    },
  );
  final List<Map<String, String>> Coupons =  List.generate(
    50,
        (index) => {
      "NumberOfCoupons":"20",
      "valueOfCoupon": "500",
      "TypeOfCoupon": "لباس",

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

  SponsorshipAdminTasksVolunteerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            title: const Text("مهام المتطوعين"),
            automaticallyImplyLeading: false,
            // actions: const [
            //   Padding(
            //     padding: EdgeInsets.symmetric(horizontal: 16),
            //     child: Center(
            //       child: Text(
            //         ConstStrings.TotalNumberOfCoupons+": 300",
            //         style: TextStyle(fontSize: 16, color: Colors.white),
            //       ),
            //     ),
            //   )
            // ],
          ),
          body: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 600,
                    child: TabBar(
                      labelColor: ConstColors.darkBlue,

                      indicatorColor: ConstColors.darkBlue,

                      dividerColor: Colors.white,
                      tabs: const [
                        Tab(text:'المهام المعلقة'),
                        Tab(text:'المهام قيد التنفيذ'),
                        Tab(text: 'المهام المنفذة'),
                        Tab(text: 'المهام الملغاة'),

                      ],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        buildPendingTasksTab(context),
                        buildTasksInProgressTab(context),
                        buildExecutedTasksTab(context),
                        buildCanceledTasksTab(context),


                      ],
                    ),
                  ),
                ],
              ),
              Positioned(
                bottom: 16,
                left: 16,
                child: customButton(
                  textColor:  Colors.white,
                  iconColor:  Colors.white,
                  color: ConstColors.orange,
                  onPressed: () {
                    final _formKey = GlobalKey<FormState>();
                    final TaskNameController = TextEditingController();
                    final TaskDescriptionController = TextEditingController();
                    final volunteersController = TextEditingController();



                    showCustomDialog(
                      context: context,
                      title: "إضافة مهمة جديدة",
                      contentBuilder: (setStateDialog) {
                        return [
                          SingleChildScrollView(
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 6),
                                  Text(
                                    "يرجى إدخال اسم المهمة ووصفها واختيار المتطوعين لإنجازها.",
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                  const SizedBox(height: 40),

                                  const SizedBox(height: 20),
                                  buildTextFormField(
                                    prefixIcon: Icons.task_outlined,
                                    controller: TaskNameController,
                                    label:ConstStrings.TaskName,
                                    keyboardType: TextInputType.text,

                                  ),
                                  const SizedBox(height: 20),
                                  buildTextFormField(
                                    prefixIcon: Icons.task_outlined,

                                    controller: TaskDescriptionController,
                                    label: ConstStrings.TaskDescription,
                                    keyboardType: TextInputType.text,
                                  ),
                                  const SizedBox(height: 20),
                                  // buildTextFormField(
                                  //   prefixIcon: Icons.people_outline,
                                  //
                                  //   controller: TaskDescriptionController,
                                  //   label: "اختر المتطوعين  ",
                                  //   keyboardType: TextInputType.text,
                                  // ),
                                  GestureDetector(
                                    onTap: () {
                                      showVolunteerSelectionDialog(
                                        context: context,
                                        allVolunteers: [ "ليلى", "محمد", "سارة", "خالد", "ليلى", "محمد", "سارة", "خالد","أحمد", "ليلى", "محمد", "سارة", "خالد"], // استبدلها لاحقًا بالبيانات من API
                                        onSelected: (selected) {
                                          setStateDialog(() {
                                            volunteersController.text = "تم اختيار ${selected.length} متطوع${selected.length == 1 ? '' : 'ين'}";
                                            // volunteersController.text = selected.join(", ");

                                          });
                                        },
                                      );
                                    },
                                    child: AbsorbPointer(
                                      child: buildTextFormField(
                                        prefixIcon: Icons.people_outline,
                                        controller: volunteersController,
                                        label: "اختر المتطوعين",
                                      ),
                                    ),
                                  ),


                                  const SizedBox(height: 30),
                                ],
                              ),
                            ),
                          ),
                        ];
                      },

                      primaryButtonText: "حفظ",
                      primaryButtonIcon: Icons.save,
                      primaryButtonAction: () {
                        if (_formKey.currentState!.validate()) {

                        }
                      },

                      secondaryButtonText: "تجاهل",
                      secondaryButtonIcon: Icons.cancel,
                      secondaryButtonAction: () {
                        Navigator.of(context).pop(); // إغلاق النافذة فقط
                      },
                    );
                  },
                  text:ConstStrings.AddTask ,
                  icon: Icons.add,
                ),

              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget buildPendingTasksTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 1),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(

              children: [
                // _buildTableHeader(),
                SizedBox(
                  width: 770,
                  child: buildCustomTableHeader(
                    [
                      CustomTableCell(text: ConstStrings.TaskName ,
                        textColor: ConstColors.darkBlue,),
                      // CustomTableCell(text:ConstStrings.TaskDescription,
                      //   textColor: ConstColors.darkBlue,),
                      // CustomTableCell(text: '',
                      //   textColor: ConstColors.darkBlue,),
                      Container(
                        width: 300,
                        padding: const EdgeInsets.all(12),
                        alignment: Alignment.centerRight,
                        child:
                            Text(
                              ConstStrings.TaskDescription,
                              style:  TextStyle(fontSize: 14,
                                color: ConstColors.darkBlue  ,

                              ),
                            ),
                      ),
                      CustomTableCell(text: "", isIcon: true), // للحذف
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 770,
                  height: screenHeight *0.76,
                  child: ListView.builder(
                    itemCount: stores.length,
                    itemBuilder: (context, index) {
                      final store = stores[index];

                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: store['name'] ?? ""),
                          // CustomTableCell(text: store['type'] ?? ""),
                          // CustomTableCell(text: store['gender'] ?? ""),
                          Container(
                            width: 300,
                            padding: const EdgeInsets.all(12),
                            alignment: Alignment.centerRight,
                            child:
                            Text(
                              store['gender'] ?? "",
                              style:  TextStyle(fontSize: 14,
                                color: Colors.black  ,

                              ),
                            ),
                          ),
                          Container(
                            width: 200,
                            padding: const EdgeInsets.all(12),
                            alignment: Alignment.center,
                            child:TextButton(
                                onPressed:() {
                                  Navigat_To(context, TaskDetailsScreen());


                                } ,
                                child:   Text(
                                  ConstStrings.ViewDetails,
                                  style:  TextStyle(fontSize: 14,
                                    color: ConstColors.orange  ,
                                      fontWeight: FontWeight.normal,
                                  ),
                                ),)

                          ),
                        CustomTableCell(
                            child: Tooltip(
                              message: ConstStrings.DeleteTask,
                              child: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                },
                              ),
                            ),
                            isIcon: true,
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
    );
  }
  Widget buildTasksInProgressTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 1),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(

              children: [
                // _buildTableHeader(),
                SizedBox(
                  width: 770,
                  child: buildCustomTableHeader(
                    [
                      CustomTableCell(text: ConstStrings.TaskName ,
                        textColor: ConstColors.darkBlue,),
                      // CustomTableCell(text:ConstStrings.TaskDescription,
                      //   textColor: ConstColors.darkBlue,),
                      // CustomTableCell(text: '',
                      //   textColor: ConstColors.darkBlue,),
                      Container(
                        width: 300,
                        padding: const EdgeInsets.all(12),
                        alignment: Alignment.centerRight,
                        child:
                        Text(
                          ConstStrings.TaskDescription,
                          style:  TextStyle(fontSize: 14,
                            color: ConstColors.darkBlue  ,

                          ),
                        ),
                      ),
                      CustomTableCell(text: "", isIcon: true), // للحذف
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 770,
                  height: screenHeight *0.76,
                  child: ListView.builder(
                    itemCount: stores.length,
                    itemBuilder: (context, index) {
                      final store = stores[index];

                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: store['name'] ?? ""),
                          // CustomTableCell(text: store['type'] ?? ""),
                          // CustomTableCell(text: store['gender'] ?? ""),
                          Container(
                            width: 300,
                            padding: const EdgeInsets.all(12),
                            alignment: Alignment.centerRight,
                            child:
                            Text(
                              store['gender'] ?? "",
                              style:  TextStyle(fontSize: 14,
                                color: Colors.black  ,

                              ),
                            ),
                          ),
                          Container(
                              width: 200,
                              padding: const EdgeInsets.all(12),
                              alignment: Alignment.center,
                              child:TextButton(
                                onPressed:() {
                                  Navigat_To(context, TaskDetailsScreen());


                                } ,
                                child:   Text(
                                  ConstStrings.ViewDetails,
                                  style:  TextStyle(fontSize: 14,
                                    color: ConstColors.orange  ,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),)

                          ),
                          CustomTableCell(
                            child: Tooltip(
                              message: ConstStrings.DeleteTask,
                              child: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                },
                              ),
                            ),
                            isIcon: true,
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
    );
  }
  Widget buildExecutedTasksTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 1),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(

              children: [
                // _buildTableHeader(),
                SizedBox(
                  width: 770,
                  child: buildCustomTableHeader(
                    [
                      CustomTableCell(text: ConstStrings.TaskName ,
                        textColor: ConstColors.darkBlue,),
                      // CustomTableCell(text:ConstStrings.TaskDescription,
                      //   textColor: ConstColors.darkBlue,),
                      // CustomTableCell(text: '',
                      //   textColor: ConstColors.darkBlue,),
                      Container(
                        width: 300,
                        padding: const EdgeInsets.all(12),
                        alignment: Alignment.centerRight,
                        child:
                        Text(
                          ConstStrings.TaskDescription,
                          style:  TextStyle(fontSize: 14,
                            color: ConstColors.darkBlue  ,

                          ),
                        ),
                      ),
                      CustomTableCell(text: "", isIcon: true), // للحذف
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 770,
                  height: screenHeight *0.76,
                  child: ListView.builder(
                    itemCount: stores.length,
                    itemBuilder: (context, index) {
                      final store = stores[index];

                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: store['name'] ?? ""),
                          // CustomTableCell(text: store['type'] ?? ""),
                          // CustomTableCell(text: store['gender'] ?? ""),
                          Container(
                            width: 300,
                            padding: const EdgeInsets.all(12),
                            alignment: Alignment.centerRight,
                            child:
                            Text(
                              store['gender'] ?? "",
                              style:  TextStyle(fontSize: 14,
                                color: Colors.black  ,

                              ),
                            ),
                          ),
                          Container(
                              width: 200,
                              padding: const EdgeInsets.all(12),
                              alignment: Alignment.center,
                              child:TextButton(
                                onPressed:() {
                                  Navigat_To(context, TaskDetailsScreen());


                                } ,
                                child:   Text(
                                  ConstStrings.ViewDetails,
                                  style:  TextStyle(fontSize: 14,
                                    color: ConstColors.orange  ,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),)

                          ),
                          CustomTableCell(
                            child: Tooltip(
                              message: ConstStrings.DeleteTask,
                              child: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                },
                              ),
                            ),
                            isIcon: true,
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
    );
  }
  Widget buildCanceledTasksTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 1),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(

              children: [
                // _buildTableHeader(),
                SizedBox(
                  width: 710,
                  child: buildCustomTableHeader(
                    [
                      CustomTableCell(text: ConstStrings.TaskName ,
                        textColor: ConstColors.darkBlue,),
                      // CustomTableCell(text:ConstStrings.TaskDescription,
                      //   textColor: ConstColors.darkBlue,),
                      // CustomTableCell(text: '',
                      //   textColor: ConstColors.darkBlue,),
                      Container(
                        width: 300,
                        padding: const EdgeInsets.all(12),
                        alignment: Alignment.centerRight,
                        child:
                        Text(
                          ConstStrings.TaskDescription,
                          style:  TextStyle(fontSize: 14,
                            color: ConstColors.darkBlue  ,

                          ),
                        ),
                      ),
                      // CustomTableCell(text: "", isIcon: true), // للحذف
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 710,
                  height: screenHeight *0.76,
                  child: ListView.builder(
                    itemCount: stores.length,
                    itemBuilder: (context, index) {
                      final store = stores[index];

                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: store['name'] ?? ""),
                          // CustomTableCell(text: store['type'] ?? ""),
                          // CustomTableCell(text: store['gender'] ?? ""),
                          Container(
                            width: 300,
                            padding: const EdgeInsets.all(12),
                            alignment: Alignment.centerRight,
                            child:
                            Text(
                              store['gender'] ?? "",
                              style:  TextStyle(fontSize: 14,
                                color: Colors.black  ,

                              ),
                            ),
                          ),
                          Container(
                              width: 200,
                              padding: const EdgeInsets.all(12),
                              alignment: Alignment.center,
                              child:TextButton(
                                onPressed:() {
Navigat_To(context, TaskDetailsScreen());
                                } ,
                                child:   Text(
                                  ConstStrings.ViewDetails,
                                  style:  TextStyle(fontSize: 14,
                                    color: ConstColors.orange  ,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),)

                          ),
                          // CustomTableCell(
                          //   child: Tooltip(
                          //     message: ConstStrings.DeleteTask,
                          //     child: IconButton(
                          //       icon: const Icon(Icons.delete, color: Colors.red),
                          //       onPressed: () {
                          //       },
                          //     ),
                          //   ),
                          //   isIcon: true,
                          // ),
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
    );
  }



}
