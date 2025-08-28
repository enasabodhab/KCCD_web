import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kccd_web/constant/colors.dart';

import '../../bloc/AddAdmin cubit/AddAdmin_cubit.dart';
import '../../bloc/AddAdmin cubit/AddAdmin_state.dart';
import '../../component/components.dart';
import '../../constant/strings.dart';
import 'SuperAdminAddAdmin1.dart';
import 'SuperAdminAddAdmin3.dart';


class AddAdmin2 extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onCancel;
  const AddAdmin2({
    Key? key,
    required this.onNext,
    required this.onBack,
    required this.onCancel,
  }) : super(key: key);

  @override
  State<AddAdmin2> createState() => _AddAdmin2State();
}

bool _isPasswordVisible = false;
bool isPasswordVisible = false;

class _AddAdmin2State extends State<AddAdmin2> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController firstNameController;
  late TextEditingController fatherNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override

  @override
  void initState() {
    super.initState();
    firstNameController = TextEditingController();
    fatherNameController = TextEditingController();
    lastNameController = TextEditingController();

    emailController = TextEditingController();
    passwordController = TextEditingController();
  }
  @override
  void dispose() {
    firstNameController.dispose();
    fatherNameController.dispose();
    lastNameController.dispose();

    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }







  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth >= 800;

    return
       Material(
         child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1800),
            decoration: BoxDecoration(
              color: ConstColors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                ),
              ],
            ),
            child: isWideScreen
                ? Row(
              textDirection: TextDirection.rtl,
              children: [
                Expanded(flex: 2, child: buildStepsSection()),
                Expanded(flex: 3, child: buildFormSection()),
              ],
            )
                : SingleChildScrollView(
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Column(
                  children: [
                    buildStepsSection(),
                    buildFormSection(),
                  ],
                ),
              ),
            ),
          ),
               ),
       );

  }

  Widget buildFormSection() {
    return BlocProvider(
      create: (context) => AddAdminCubit(),

      child: BlocConsumer<AddAdminCubit,AddAdminState>(
        listener:(context, state)  {
          if(state is AddAdminSuccessState){
            widget.onNext(); // زر حفظ

            final model = AddAdminCubit.get(context).addAdminModel;
            if (model != null) {
              showTopLeftSnackbar(context, model.message);
              print(model.message);
            }



          }else if (state is AddAdminErrorState){
            print('error');

            print('error');
            print('error: ${state.error}');
            //
            // final model = AddAdminCubit.get(context).addAdminModel;
            // if (model != null) {
            //   showTopLeftSnackbar(context, model.message);
            //   print(model.message);
            // }

            // if (state.errorModel?.errors?.email != null) {
            //   print('تفاصيل البريد: ${state.errorModel!.errors!.email.first}');
            // }
            // if (state. != null) {
            //   print('تفاصيل البريد: ${state.errorModel!.message}');
            //   showTopLeftSnackbar(context,
            //       'Failed to add addmin: ${state.errorModel!.message}');
            //
            // }
            showTopLeftSnackbar(context,
                ' ${state.error}', isError: true);


          }

        },
        builder: (context, state) {

          return  Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: const EdgeInsets.only(left: 200, right: 60, top: 120),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ConstStrings.AdultCoursesProgram,
                          style: GoogleFonts.cairo(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: ConstColors.darkBlue)),
                      const SizedBox(height: 6),
                      Text(ConstStrings.Please_enter_the_administrator_s_name_email_address_and_password,
                          style: GoogleFonts.cairo(color: Colors.grey[600])),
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
                        label: ConstStrings.enterYourEmail,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 20),

                      buildTextFormField(
                        controller: passwordController,
                        label: ConstStrings.enterYourPassword,
                        obscureText: true,
                        isPasswordVisible: isPasswordVisible,
                        onTogglePasswordVisibility: () {
                          setState(() {
                            isPasswordVisible = !isPasswordVisible;
                          });
                        },
                      ),
                      const SizedBox(height: 30),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              widget.onNext(); // زر تجاهل
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text('تجاهل',
                                style: TextStyle(color: Colors.white)),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                // widget.onNext(); // زر حفظ
                                AddAdminCubit.get(context).AddAdmin(
                                    FirstName: firstNameController.text,
                                    FatherName: fatherNameController.text,
                                    LastName: lastNameController.text,
                                    email: emailController.text,
                                    password: passwordController.text,
                                    program_id: 3);                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ConstColors.orange,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text('حفظ',
                                style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),

              ),
            ),
          );
        },

      ),
    );
  }



  Widget buildStepsSection() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        decoration: BoxDecoration(
          color: ConstColors.lightBloue.withOpacity(0.1),
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إضافة مدير لبرنامج',
              style: GoogleFonts.cairo(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: ConstColors.darkBlue,
              ),
            ),
            const SizedBox(height: 40),
            buildStep(1,ConstStrings.SponsorshipProgram,
                ConstStrings.Providing_support_to_students_in_need_to_complete_their_education, false),
            const SizedBox(height: 25),
            buildStep(2,  ConstStrings.AdultCoursesProgram,
                ConstStrings.Providing_educational_courses_for_adults_in_various_fields, true),
            const SizedBox(height: 25),
            buildStep(3, ConstStrings.Junior_Courses_Program,
                ConstStrings.Training_and_qualifying_children_with_educational_and_entertainment_programs, false),
            const SizedBox(height: 25),
            buildStep(4,ConstStrings.Volunteer_Program,
                ConstStrings.Aims_to_involve_volunteers_in_the_association_s_activities, false),
            const SizedBox(height: 25),
            buildStep(5, ConstStrings.Library_Program,
                ConstStrings.Providing_library_and_reading_services_for_all_groups, false),
          ],
        ),
      ),
    );
  }

  Widget buildStep(int number, String title, String subtitle, bool isActive) {
    final activeColor = ConstColors.darkBlue;
    final inactiveColor = Colors.grey;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 15,
          backgroundColor:
          isActive ? activeColor : inactiveColor.withOpacity(0.3),
          child: Text(
            number.toString(),
            style: TextStyle(
              color: isActive ? Colors.white : inactiveColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.cairo(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: isActive ? activeColor : inactiveColor),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: GoogleFonts.cairo(
                    fontSize: 14,
                    color: isActive
                        ? activeColor
                        : inactiveColor.withOpacity(0.7)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
