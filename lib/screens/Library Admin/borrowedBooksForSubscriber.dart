import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/Save_thing.dart';
import 'package:kccd_web/bloc/%20borrowingsReturn%20cubit/borrowingsReturn_state.dart';
import '../../bloc/ borrowingsReturn cubit/borrowingsReturn_cubit.dart';
import '../../bloc/GetBorrowedBooks cubit/GetBorrowedBooks_cubit.dart';
import '../../bloc/GetBorrowedBooks cubit/GetBorrowedBooks_state.dart';
import '../../component/components.dart';
import '../../component/tableComponents.dart';
import '../../component/dialog_component.dart';
import '../../constant/colors.dart';

class borrowedBooksForSubscriber extends StatefulWidget {
  const borrowedBooksForSubscriber({super.key});

  @override
  State<borrowedBooksForSubscriber> createState() => _borrowedBooksForSubscriberState();
}

class _borrowedBooksForSubscriberState extends State<borrowedBooksForSubscriber> {



  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: BlocProvider(
        create: (context) => GetBorrowedBookCubit()..getBorrowedBook(),
        child: Scaffold(
          appBar: AppBar(
            title: const Text(
              "الكتب المستعارة",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: ConstColors.darkBlue,
          ),
          body: BlocBuilder<GetBorrowedBookCubit, GetBorrowedBookState>(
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
                            // const CustomTableCell(text: 'القسم', textColor: ConstColors.darkBlue),
                            // const CustomTableCell(text: 'تاريخ الاستعارة', textColor: ConstColors.darkBlue),
                            const CustomTableCell(text: 'حالة الكتاب', textColor: ConstColors.darkBlue),
                          ]),
                          const SizedBox(height: 4),
                          ConditionalBuilder(
                            condition: state is GetBorrowedBookSuccessState,
                            builder: (context) {
                              final cubit = GetBorrowedBookCubit.get(context);
                              final list = cubit.GetBorrowedBookModel.borrowedBooks;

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
                                        CustomTableCell(text: book.book.title),

                                        // CustomTableCell(text: book.),
                                        // CustomTableCell(text: book.),
                                        CustomTableCell(text: book.book.physicalState),


                                      ],
                                    );
                                  },
                                ),
                              );
                            },
                            fallback: (context) {
                              if (state is GetBorrowedBookLoadingState) {
                                return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue));
                              } else if (state is GetBorrowedBookErrorState) {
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
        ),
      ),
    );
  }
}
