import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Save_thing.dart';
import '../../bloc/AddLibrarySection cubit/AddLibrarySectionState.dart';
import '../../bloc/AddLibrarySection cubit/Addlibrary_section_cubit.dart';
import '../../bloc/AllSectionsLibrary/AllSectionsCubit.dart';
import '../../bloc/AllSectionsLibrary/AllSectionsState.dart';
import '../../bloc/DeleteSection/DeleteSectionCubit.dart';
import '../../bloc/DeleteSection/DeleteSectionState.dart';
import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../models/DeleteSectionModel.dart';
import 'SectionBooksScreen.dart';

class LibrarySectionsScreen extends StatefulWidget {
  const LibrarySectionsScreen({super.key});

  @override
  State<LibrarySectionsScreen> createState() => _LibrarySectionsScreenState();
}

class _LibrarySectionsScreenState extends State<LibrarySectionsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AllSectionsCubit()..getAllSections()),
        BlocProvider(create: (context) => DeleteSectionCubit()),
      ],
      child: BlocConsumer<AllSectionsCubit, AllSectionsState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              appBar: AppBar(
                title: const Text("أقسام المكتبة"),
                automaticallyImplyLeading: false,
              ),
              body: Padding(
                padding: const EdgeInsets.all(8),
                child: Stack(
                  children: [
                    Positioned(
                      right: 16,
                      top: 10,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          children: [
                            SizedBox(
                              width: 800,
                              child: buildCustomTableHeader([
                                CustomTableCell(
                                    text: "اسم القسم",
                                    textColor: ConstColors.darkBlue),
                                CustomTableCell(
                                    text: "وصف القسم",
                                    textColor: ConstColors.darkBlue),
                                CustomTableCell(
                                    text: "عدد الكتب",
                                    textColor: ConstColors.darkBlue),
                                CustomTableCell(text: "", isIcon: true),
                                CustomTableCell(text: "", isIcon: true),
                              ]),
                            ),
                            const SizedBox(height: 7),
                            SizedBox(
                              width: 800,
                              height: screenHeight * 0.74,
                              child: ConditionalBuilder(
                                condition: state is! AllSectionsLoadingState,
                                builder: (context) {
                                  final sections =
                                      AllSectionsCubit.get(context)
                                          .allSectionsModel
                                          .sections;

                                  if (sections.isEmpty) {
                                    return const Center(
                                      child: Text(
                                        'لا توجد أقسام لعرضها',
                                        style: TextStyle(
                                          fontFamily: "Cairo",
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    );
                                  }

                                  return ListView.builder(
                                    itemCount: sections.length,
                                    itemBuilder: (context, index) {
                                      final section = sections[index];
                                      return buildCustomTableRow(
                                        cells: [
                                          CustomTableCell(
                                              text: section.sectionName ?? ""),
                                          CustomTableCell(
                                              text: section.description ?? ""),
                                          CustomTableCell(
                                              text: section.booksCount.toString()),
                                          CustomTableCell(
                                            isIcon: true,
                                            child: IconButton(
                                              icon: const Icon(
                                                Icons.visibility,
                                                color: ConstColors.orange,
                                              ),
                                              onPressed: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (_) =>
                                                        SectionBooksScreen(
                                                          sectionTitle: section.sectionName,
                                                          sectionId: section.id,
                                                        ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          // ✅ تعديل زر الحذف ليعمل مع BlocProvider.value
                                          CustomTableCell(
                                            isIcon: true,
                                            child: BlocProvider.value(
                                              value: DeleteSectionCubit.get(context),
                                              child: BlocConsumer<DeleteSectionCubit, DeleteSectionState>(
                                                listener: (context, state) {
                                                  if (state is DeleteSectionSuccessState) {
                                                    Navigator.of(context).pop(); // إغلاق الـ Dialog
                                                    showTopLeftSnackbar(
                                                        context, state.deleteSectionModel.message);
                                                    AllSectionsCubit.get(context).getAllSections();
                                                  } else if (state is DeleteSectionErrorState) {
                                                    Navigator.of(context).pop(); // إغلاق الـ Dialog
                                                    showTopLeftSnackbar(context, state.error, isError: true);
                                                  }
                                                },
                                                builder: (context, state) {
                                                  return Tooltip(
                                                    message: 'حذف القسم',
                                                    child: IconButton(
                                                      icon: const Icon(Icons.delete, color: Colors.red),
                                                      onPressed: () {
                                                        saveThing.sectionId = section.id;
                                                        showCustomDialog(
                                                          customHeight: 250,
                                                          customWidth: 250,
                                                          context: context,
                                                          title: "تأكيد حذف القسم",
                                                          contentBuilder: (_) => [
                                                            const Text(
                                                              "هل أنت متأكد أنك تريد حذف هذا القسم؟",
                                                              style: TextStyle(fontSize: 16),
                                                            ),
                                                          ],
                                                          primaryButtonText: "تأكيد",
                                                          primaryButtonIcon: Icons.check,
                                                          primaryButtonAction: () {
                                                            DeleteSectionCubit.get(context).deleteSection();
                                                          },
                                                          secondaryButtonText: "تجاهل",
                                                          secondaryButtonIcon: Icons.cancel,
                                                          secondaryButtonAction: () {
                                                            Navigator.of(context).pop();
                                                          },
                                                        );
                                                      },
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                fallback: (context) => const Center(
                                  child: CircularProgressIndicator(
                                      color: ConstColors.darkBlue),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ✅ زر "إضافة قسم جديد"
                    BlocProvider(
                      create: (context) => AddSectionCubit(),
                      child: BlocConsumer<AddSectionCubit, AddSectionState>(
                        listener: (context, state) {
                          if (state is AddSectionSuccessState) {
                            Navigator.of(context).pop();
                            AllSectionsCubit.get(context).getAllSections();
                            showTopLeftSnackbar(context,
                                "تم إضافة القسم بنجاح");
                          } else if (state is AddSectionErrorState) {
                            showTopLeftSnackbar(
                                context, state.error, isError: true);
                          }
                        },
                        builder: (context, state) {
                          return Positioned(
                            bottom: 16,
                            left: 16,
                            child: customButton(
                              textColor: Colors.white,
                              iconColor: Colors.white,
                              color: ConstColors.orange,
                              onPressed: () {
                                final _formKey = GlobalKey<FormState>();
                                final titleController = TextEditingController();
                                final descController = TextEditingController();

                                showCustomDialog(
                                  context: context,
                                  title: "إضافة قسم جديد",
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
                                                "يرجى إدخال اسم القسم ووصفه.",
                                                style: TextStyle(
                                                    color: Colors.grey[600]),
                                              ),
                                              const SizedBox(height: 40),
                                              buildTextFormField(
                                                controller: titleController,
                                                label: "اسم القسم",
                                                keyboardType: TextInputType.text,
                                              ),
                                              const SizedBox(height: 20),
                                              buildTextFormField(
                                                controller: descController,
                                                label: "وصف القسم",
                                                keyboardType: TextInputType.text,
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
                                      AddSectionCubit.get(context).addSection(
                                        SectionName: titleController.text,
                                        description: descController.text,
                                      );
                                    }
                                  },
                                  secondaryButtonText: "تجاهل",
                                  secondaryButtonIcon: Icons.cancel,
                                  secondaryButtonAction: () {
                                    Navigator.of(context).pop();
                                  },
                                );
                              },
                              text: "إضافة قسم جديد",
                              icon: Icons.add,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
