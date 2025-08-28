import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kccd_web/Save_thing.dart';
import '../../bloc/AddAdmin cubit/AddAdmin_cubit.dart';
import '../../bloc/AddAdmin cubit/AddAdmin_state.dart';
import '../../bloc/DeleteAdmin cubit/DeleteAdmin_cubit.dart';
import '../../bloc/DeleteAdmin cubit/DeleteAdmin_state.dart';
import '../../bloc/GetAllAdmins cubit/GetAllAdmins_cubit.dart';
import '../../bloc/GetAllAdmins cubit/GetAllAdmins_state.dart';
import '../../bloc/UpdateAdminInformation cubit/UpdateAdminInformation_cubit.dart';
import '../../bloc/UpdateAdminInformation cubit/UpdateAdminInformation_state.dart';
import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';

class AdminManagementScreen extends StatefulWidget {

  AdminManagementScreen({super.key});

  @override
  State<AdminManagementScreen> createState() => _AdminManagementScreenState();
}

class _AdminManagementScreenState extends State<AdminManagementScreen> {


  final List<String> allPrograms = [
    "برنامج المتطوعين",
    "برنامج كفالة طالب علم فقير",
    "برنامج دورات الكبار",
    "برنامج دورات الصغار",
    "برنامج المكتبة",
  ];

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocProvider(
      create: (context) => AllAdminsCubit()..getAllAdmins(),
      child:  BlocConsumer<AllAdminsCubit,AllAdminsState>(
        listener: (context, state) {

        },
        builder: (context, state) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              appBar: AppBar(
                title: const Text("إدارة المديرين"),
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
                              child: buildCustomTableHeader(
                                [
                                  CustomTableCell(text: "الاسم", textColor: ConstColors.darkBlue),
                                  CustomTableCell(text: "البريد الإلكتروني", textColor: ConstColors.darkBlue),
                                  CustomTableCell(text: "البرنامج", textColor: ConstColors.darkBlue),
                                  // CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
                                  CustomTableCell(text: "", isIcon: true),

                                  CustomTableCell(text: "", isIcon: true),
                                ],
                              ),
                            ),
                            const SizedBox(height: 7),
                            SizedBox(
                              width: 800,
                              height: screenHeight * 0.74,
                              child:ConditionalBuilder(
                                condition: state is! AllAdminsLoadingState,
                                builder: (context) =>  ListView.builder(
                                  itemCount:AllAdminsCubit.get(context).AllAdminsModel.admins.length,
                                  itemBuilder: (context, index) {
                                    if(AllAdminsCubit.get(context).AllAdminsModel.admins.isEmpty){
                                      return Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Center(
                                            child: Text(
                                              'لا يوجد مدارء لعرضهم ',
                                              style:TextStyle(fontFamily: "Cairo",
                                                fontWeight: FontWeight.bold,
                                              color: Colors.grey,
                                              fontSize: 50),


                                            ),
                                          ),
                                        ],
                                      );
                                    }else
                                  {
                                    final manager = AllAdminsCubit.get(context).AllAdminsModel.admins[index];

                                    return buildCustomTableRow(
                                      cells: [
                                        CustomTableCell(text: manager.FullName ?? ""),
                                        CustomTableCell(text: manager.email?? ""),
                                        CustomTableCell(text: manager.program.ProgramName ?? ""),
                                        BlocProvider(
                                          create: (context) => UpdateAdminInformationCubit(),

                                          child: BlocConsumer<UpdateAdminInformationCubit,UpdateAdminInformationState>(
                                            listener:(context, state)  {
                                              if(state is UpdateAdminInformationSuccessState){
                                                Navigator.of(context).pop(); // إغلاق النافذة
                                                AllAdminsCubit.get(context).getAllAdmins();

                                                final model = UpdateAdminInformationCubit.get(context).updateAdminInformationModel;
                                                if (model != null) {
                                                  showTopLeftSnackbar(context, model.message);
                                                  print(model.message);
                                                }



                                              }else if (state is UpdateAdminInformationErrorState){
                                                print('error');

                                                print('error');
                                                print('error: ${state.error}');
                                                showTopLeftSnackbar(context,
                                                    '${state.error}', isError: true);


                                              }

                                            },
                                    builder:(context, state){
                                              return  CustomTableCell(
                                                child: Tooltip(
                                                  message:' تعديل مدير البرنامج',

                                                  child: IconButton(
                                                    icon: const Icon(Icons.edit, color: ConstColors.darkBlue),
                                                    onPressed: () {
                                                      final _formKey = GlobalKey<FormState>();
                                                      // final nameController = TextEditingController(text: manager.FullName);
                                                      final  firstNameController = TextEditingController();
                                                      final  fatherNameController = TextEditingController();
                                                      final  lastNameController = TextEditingController();
                                                      final emailController = TextEditingController();
                                                      final passwordController = TextEditingController();

                                                      showCustomDialog(
                                                        context: context,
                                                        title: "  تعديل مدير البرنامج",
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
                                                                      "يرجى إدخال البيانات الجديدة لمدير البرنامج: اسم المدير، بريده الإلكتروني، وكلمة المرور  .",
                                                                      style: TextStyle(color: Colors.grey[600]),
                                                                    ),
                                                                    const SizedBox(height: 40),


                                                                    buildTextFormField(
                                                                      controller: firstNameController,
                                                                      label: ConstStrings.name,
                                                                      keyboardType: TextInputType.name,
                                                                    ),
                                                                    const SizedBox(height: 20),
                                                                    buildTextFormField(
                                                                      controller: fatherNameController,
                                                                      label: ConstStrings.fathername,
                                                                      keyboardType: TextInputType.name,
                                                                    ),
                                                                    const SizedBox(height: 20),
                                                                    buildTextFormField(
                                                                      controller: lastNameController,
                                                                      label: ConstStrings.lastname,
                                                                      keyboardType: TextInputType.name,
                                                                    ),
                                                                    const SizedBox(height: 20),
                                                                    buildTextFormField(
                                                                      controller: emailController,
                                                                      label: "البريد الإلكتروني",
                                                                      keyboardType: TextInputType.emailAddress,
                                                                    ),
                                                                    const SizedBox(height: 20),
                                                                    buildTextFormField(
                                                                      controller: passwordController,
                                                                      label: "كلمة المرور",
                                                                      obscureText: true,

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
                                                          saveThing.admin_Id=manager.id;
                                                          if (_formKey.currentState!.validate()) {

                                                            UpdateAdminInformationCubit.get(context).updateAdminInformation(
                                                              FirstName: firstNameController.text,
                                                              FatherName: fatherNameController.text,
                                                              LastName: lastNameController.text,
                                                              email: emailController.text,
                                                              password: passwordController.text,);

                                                          }
                                                        },

                                                        secondaryButtonText: "تجاهل",
                                                        secondaryButtonIcon: Icons.cancel,
                                                        secondaryButtonAction: () {
                                                          Navigator.of(context).pop(); // إغلاق النافذة فقط
                                                        },
                                                      );
                                                    },

                                                  ),
                                                ),
                                                isIcon: true,
                                              );
                                    },

                                          ),
                                        ),
                                        BlocProvider(
                                          create: (context) => DeleteAdminCubit(),
                                          child: BlocConsumer<DeleteAdminCubit, DeleteAdminState>(
                                            listener: (context, state) {
                                              if (state is DeleteAdminSuccessState) {
                                                Navigator.of(context).pop(); // إغلاق النافذة
                                                AllAdminsCubit.get(context).getAllAdmins(); // تحديث المدراء
                                                showTopLeftSnackbar(context, DeleteAdminCubit.get(context).deleteAdminModel!.message);
                                              } else if (state is DeleteAdminErrorState) {
                                                Navigator.of(context).pop(); // إغلاق النافذة
                                                showTopLeftSnackbar(context, state.error, isError: true);
                                              }
                                            },
                                            builder: (context, state) {
                                              return CustomTableCell(
                                                child: Tooltip(
                                                  message: 'حذف المدير',
                                                  child: IconButton(
                                                    icon: const Icon(Icons.delete, color: Colors.red),
                                                    onPressed: () {
                                                      saveThing.admin_Id = manager.id;

                                                      showCustomDialog(
                                                        customHeight: 250,
                                                        customWidth: 250,
                                                        context: context,
                                                        title: "تأكيد حذف المدير",
                                                        contentBuilder: (_) => [
                                                          const Text("هل أنت متأكد أنك تريد حذف هذا المدير؟",
                                                              style: TextStyle(fontSize: 16)),
                                                        ],
                                                        primaryButtonText: "تأكيد",
                                                        primaryButtonIcon: Icons.check,
                                                        primaryButtonAction: () {
                                                          DeleteAdminCubit.get(context).deleteAdmin();
                                                        },
                                                        secondaryButtonText: "تجاهل",
                                                        secondaryButtonIcon: Icons.cancel,
                                                        secondaryButtonAction: () {
                                                          Navigator.of(context).pop(); // فقط أغلق النافذة
                                                        },
                                                      );
                                                    },
                                                  ),
                                                ),
                                                isIcon: true,
                                              );
                                            },
                                          ),
                                        ),

                                      ],
                                    );
                                  }
                                  },
                                ),
                                fallback:(contex)=>Center(child: CircularProgressIndicator(color: ConstColors.darkBlue ,)) ,

                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ✅ زر "إضافة مدير جديد"
                    BlocProvider(
                      create: (context) => AddAdminCubit(),

                      child: BlocConsumer<AddAdminCubit,AddAdminState>(
                        listener:(context, state)  {
                          if(state is AddAdminSuccessState){
                            Navigator.of(context).pop(); // إغلاق النافذة
                            AllAdminsCubit.get(context).getAllAdmins();

                            final model = AddAdminCubit.get(context).addAdminModel;
                            if (model != null) {
                              showTopLeftSnackbar(context, model.message);
                              print(model.message);
                            }



                          }else if (state is AddAdminErrorState){
                            print('error');

                            print('error');
                            print('error: ${state.error}');
                            showTopLeftSnackbar(context,
                                '${state.error}', isError: true);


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
                                final  firstNameController = TextEditingController();
                                final  fatherNameController = TextEditingController();
                                final  lastNameController = TextEditingController();
                                final emailController = TextEditingController();
                                final passwordController = TextEditingController();
                                final programController = TextEditingController();
                                String? selectedProgram;

                                showCustomDialog(
                                  context: context,
                                  title: "إضافة مدير جديد",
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
                                                "يرجى إدخال اسم المدير، بريده الإلكتروني، وكلمة المرور  واختيار البرنامج.",
                                                style: TextStyle(color: Colors.grey[600]),
                                              ),
                                              const SizedBox(height: 40),

                                              programSelectorField(
                                                context: context,
                                                allPrograms: allPrograms,
                                                selectedProgram: selectedProgram,
                                                controller: programController,
                                                onProgramSelected: (program) {
                                                  setStateDialog(() {
                                                    selectedProgram = program;
                                                    programController.text = program;
                                                  });
                                                },
                                              ),

                                              const SizedBox(height: 20),
                                              buildTextFormField(
                                                controller: firstNameController,
                                                label: ConstStrings.name,
                                                keyboardType: TextInputType.name,
                                              ),
                                              const SizedBox(height: 20),
                                              buildTextFormField(
                                                controller: fatherNameController,
                                                label: ConstStrings.fathername,
                                                keyboardType: TextInputType.name,
                                              ),
                                              const SizedBox(height: 20),
                                              buildTextFormField(
                                                controller: lastNameController,
                                                label: ConstStrings.lastname,
                                                keyboardType: TextInputType.name,
                                              ),
                                              const SizedBox(height: 20),
                                              buildTextFormField(
                                                controller: emailController,
                                                label: "البريد الإلكتروني",
                                                keyboardType: TextInputType.emailAddress,
                                              ),
                                              const SizedBox(height: 20),
                                              buildTextFormField(
                                                controller: passwordController,
                                                label: "كلمة المرور",
                                                obscureText: true,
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
                                      // Navigator.of(context).pop(); // إغلاق النافذة
                                      if (selectedProgram == null) {
                                        showTopLeftSnackbar(context, "يرجى اختيار البرنامج");
                                        return;
                                      }
                                      final programId = allPrograms.indexOf(selectedProgram!) + 1;

                                      AddAdminCubit.get(context).AddAdmin(
                                          FirstName: firstNameController.text,
                                          FatherName: fatherNameController.text,
                                          LastName: lastNameController.text,
                                          email: emailController.text,
                                          password: passwordController.text,
                                          program_id:programId );
                                      // تنفيذ الحفظ أو الإضافة
                                    }
                                  },

                                  secondaryButtonText: "تجاهل",
                                  secondaryButtonIcon: Icons.cancel,
                                  secondaryButtonAction: () {
                                    Navigator.of(context).pop(); // إغلاق النافذة فقط
                                  },
                                );
                              },
                              text: "إضافة مدير جديد",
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
