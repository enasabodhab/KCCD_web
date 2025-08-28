import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/Save_thing.dart';
import 'package:kccd_web/bloc/%20borrowingsReturn%20cubit/borrowingsReturn_state.dart';
import '../../bloc/ borrowingsReturn cubit/borrowingsReturn_cubit.dart';
import '../../bloc/GetBorrowedBooksReport cubit/GetBorrowedBooksReport_cubit.dart';
import '../../bloc/GetBorrowedBooksReport cubit/GetBorrowedBooksReport_state.dart';
import '../../component/components.dart';
import '../../component/tableComponents.dart';
import '../../component/dialog_component.dart';
import '../../constant/colors.dart';

class BookingRequestsScreen extends StatefulWidget {
  const BookingRequestsScreen({super.key});

  @override
  State<BookingRequestsScreen> createState() => _BookingRequestsScreenState();
}

class _BookingRequestsScreenState extends State<BookingRequestsScreen> {

  void _showReturnDialog(int index) {

    showDialog(
      context: context,
      builder: (context) {
        return BlocProvider(
          create: (context) => borrowingsReturnCubit(),
          child: BlocConsumer<borrowingsReturnCubit,borrowingsReturnState>(
            listener:(context, state)  {
              if(state is borrowingsReturnSuccessState){
                Navigator.of(context).pop(); // إغلاق النافذة
                GetBorrowedBooksReportCubit.get(context).getBorrowedBooksReport(  );

                final model = borrowingsReturnCubit.get(context).BorrowingsReturnModel;
                if (model != null) {
                  showTopLeftSnackbar(context, model.message);
                  print(model.message);
                }



              }else if (state is borrowingsReturnErrorState){
                print('error');

                print('error');
                print('error: ${state.error}');
                showTopLeftSnackbar(context,
                    '${state.error}', isError: true);


              }

            },
            builder: (context, state) {
              String selectedCondition ='جيدة';

              return  Dialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: SizedBox(
                    width: 350,    // تحكم بالعرض
                    height: 250,   // تحكم بالارتفاع
                    child: StatefulBuilder(
                      builder: (context, setStateDialog) {
                        return Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Text(
                                'عدل الحالة الفيزيائية للكتاب',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: ConstColors.darkBlue,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'يرجى اختيار الحالة الجديدة للكتاب:',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                              const SizedBox(height: 10),
                              DropdownButtonFormField<String>(
                                value: selectedCondition,
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  labelText: 'الحالة',
                                ),
                                items: ['جيدة', 'سيئة'].map((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                onChanged: (newValue) {
                                  setStateDialog(() {
                                    selectedCondition = newValue!;
                                  });
                                },
                              ),
                              const Spacer(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () => Navigator.of(context).pop(),
                                    icon: const Icon(Icons.close,color: ConstColors.white,),
                                    label: const Text('إلغاء',style: TextStyle(color:ConstColors.white),),
                                    style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange),
                                  ),
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      borrowingsReturnCubit.get(context).borrowingsReturn(
                                          PhysicalState: selectedCondition);
                                      // setState(() {
                                      //   borrowedBooks[index]['condition'] = selectedCondition;
                                      //   borrowedBooks.removeAt(index); // استعادة الكتاب
                                      // });
                                      // Navigator.of(context).pop();
                                    },
                                    icon: const Icon(Icons.save,color: ConstColors.white,),
                                    label: const Text('حفظ',style: TextStyle(color:ConstColors.white),),
                                    style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: BlocProvider(
        create: (context) => GetBorrowedBooksReportCubit()..getBorrowedBooksReport(),
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: const Text(
              "الكتب المستعارة",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: ConstColors.darkBlue,
          ),
          body: BlocBuilder<GetBorrowedBooksReportCubit, GetBorrowedBooksReportState>(
            builder: (context, state) {
              return Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: 1062,
                      height: screenHeight * 0.76,
                      child: Column(
                        children: [
                          buildCustomTableHeader([
                                              const CustomTableCell(text: 'اسم الكتاب', textColor: ConstColors.darkBlue),
                                              const CustomTableCell(text: 'القسم', textColor: ConstColors.darkBlue),
                                              const CustomTableCell(text: 'اسم المستعير', textColor: ConstColors.darkBlue),
                                              const CustomTableCell(text: 'تاريخ الاستعارة', textColor: ConstColors.darkBlue),
                                              const CustomTableCell(text: 'حالة الكتاب', textColor: ConstColors.darkBlue),
                                              const CustomTableCell(isIcon: true),
                          ]),
                          const SizedBox(height: 4),
                          ConditionalBuilder(
                            condition: state is GetBorrowedBooksReportSuccessState,
                            builder: (context) {
                              final cubit = GetBorrowedBooksReportCubit.get(context);
                              final list = cubit.getBorrowedBooksReportModel.data;

                              if (list.isEmpty) {
                                return Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,

                                  children: [
                                    SizedBox(height: 200,),
                                    Center(child: Text(" لا توجد كتب مستعارة ")),
                                  ],
                                );
                              }

                              return SizedBox(
                                height: screenHeight * 0.6,
                                child: ListView.builder(
                                  itemCount: list.length,
                                  itemBuilder: (context, index) {
                                    final book = list[index];

                                    return buildCustomTableRow(
                                      cells: [
                                        CustomTableCell(text: book.bookName),

                                        CustomTableCell(text: book.sectionName),
                                        CustomTableCell(text: book.borrowerName),
                                        CustomTableCell(text: book.borrowDate),
                                        CustomTableCell(text: book.bookCondition),
                                        CustomTableCell(
                                          isIcon: true,
                                          child: Tooltip(
                                            message: 'استعادة الكتاب',
                                            child: IconButton(
                                              icon: const Icon(Icons.undo, color: ConstColors.orange),
                                              onPressed: () {
                                                // saveThing.bookId=book.id;
                                                return _showReturnDialog(index);
                                              },
                                            ),
                                          ),
                                        ),

                                      ],
                                    );
                                  },
                                ),
                              );
                            },
                            fallback: (context) {
                              if (state is GetBorrowedBooksReportLoadingState) {
                                return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue));
                              } else if (state is GetBorrowedBooksReportErrorState) {
                                return Center(child: Text("حدث خطأ: ${state.error}"));
                              }
                              return const SizedBox();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          // Padding(
          //   padding: const EdgeInsets.all(16),
          //   child: Align(
          //     alignment: Alignment.topRight,
          //     child: LayoutBuilder(
          //       builder: (context, constraints) {
          //         double tableWidth = constraints.maxWidth > 1000 ? 1000 : constraints.maxWidth;
          //         return SingleChildScrollView(
          //           scrollDirection: Axis.horizontal,
          //           child: ConstrainedBox(
          //             constraints: BoxConstraints(minWidth: tableWidth),
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 buildCustomTableHeader([
          //                   const CustomTableCell(text: 'اسم الكتاب', textColor: ConstColors.darkBlue),
          //                   const CustomTableCell(text: 'القسم', textColor: ConstColors.darkBlue),
          //                   const CustomTableCell(text: 'اسم المستعير', textColor: ConstColors.darkBlue),
          //                   const CustomTableCell(text: 'تاريخ الاستعارة', textColor: ConstColors.darkBlue),
          //                   const CustomTableCell(text: 'حالة الكتاب', textColor: ConstColors.darkBlue),
          //                   const CustomTableCell(isIcon: true),
          //                 ]),
          //                 const SizedBox(height: 8),
          //                 ...borrowedBooks.asMap().entries.map((entry) {
          //                   final index = entry.key;
          //                   final book = entry.value;
          //                   return buildCustomTableRow(
          //                     cells: [
          //                       CustomTableCell(text: book['bookName'] ?? ''),
          //                       CustomTableCell(text: book['section'] ?? ''),
          //                       CustomTableCell(text: book['borrower'] ?? ''),
          //                       CustomTableCell(text: book['borrowDate'] ?? ''),
          //                       CustomTableCell(text: book['condition'] ?? ''),
          //                       CustomTableCell(
          //                         isIcon: true,
          //                         child: Tooltip(
          //                           message: 'استعادة الكتاب',
          //                           child: IconButton(
          //                             icon: const Icon(Icons.undo, color: ConstColors.orange),
          //                             onPressed: () => _showReturnDialog(index),
          //                           ),
          //                         ),
          //                       ),
          //                     ],
          //                   );
          //                 }).toList(),
          //               ],
          //             ),
          //           ),
          //         );
          //       },
          //     ),
          //   ),
          // ),
        ),
      ),
    );
  }
}
