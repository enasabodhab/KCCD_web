import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kccd_web/constant/colors.dart';

import '../../component/components.dart';
import '../../constant/strings.dart';
import 'SuperAdminAddAdmin3.dart';
import 'SuperAdminHomeScreen.dart';

class AddAdmin5 extends StatefulWidget {
  @override
  State<AddAdmin5> createState() => _AddAdmin5State();
}

class _AddAdmin5State extends State<AddAdmin5> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth >= 800;

    return Scaffold(
      backgroundColor: ConstColors.gray,
      body: Center(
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
              Expanded(
                  flex: 2,
                  child: buildStepsSection(backgroundColor: Colors.green)),
              Expanded(flex: 3, child: buildFormSection()),
            ],
          )
              : SingleChildScrollView(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Column(
                children: [
                  buildStepsSection(backgroundColor: Colors.green),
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
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.only(left: 200, right: 60, top: 120),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text( ConstStrings.Library_Program,
                  style: GoogleFonts.cairo(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: ConstColors.darkBlue)),
              const SizedBox(height: 6),
              Text(ConstStrings.Please_enter_the_administrator_s_name_email_address_and_password,
                  style: GoogleFonts.cairo(color: Colors.grey[600])),
              const SizedBox(height: 40),

              buildTextFormField(
                controller: nameController,
                label:ConstStrings.fullname ,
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
              ),
              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      showTopLeftSnackbar(context, "تم تعيين الذين قمت باختيارهم بنجاح");
                      Future.delayed(const Duration(seconds: 2), () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => Superadminhomescreen()),
                        );
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('تخطي', style: TextStyle(color: Colors.white)),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        showTopLeftSnackbar(context, "تم تعيين الذين قمت باختيارهم بنجاح");
                        Future.delayed(const Duration(seconds: 2), () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (context) => Superadminhomescreen()),
                          );
                        });
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ConstColors.orange,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('التالي', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextFormField({
    required TextEditingController controller,
    required String label,
    TextInputType? keyboardType,
    bool obscureText = false,
  }) {
    IconData? prefixIcon;
    if (label == 'البريد الإلكتروني') {
      prefixIcon = Icons.email_outlined;
    } else if (label == 'كلمة المرور') {
      prefixIcon = Icons.lock_outline;
    } else if (label == 'الاسم الكامل') {
      prefixIcon = Icons.person_outline;
    }

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: label == 'كلمة المرور' ? !_isPasswordVisible : obscureText,
      style: const TextStyle(
        color: Colors.grey,
        fontSize: 14,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'الرجاء إدخال $label';
        }
        if (label == 'البريد الإلكتروني' &&
            !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
          return 'الرجاء إدخال بريد إلكتروني صحيح';
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.cairo(fontSize: 13),
        prefixIcon:
        prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
        suffixIcon: label == 'كلمة المرور'
            ? IconButton(
          icon: Icon(
            _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() {
              _isPasswordVisible = !_isPasswordVisible;
            });
          },
        )
            : null,
        filled: true,
        fillColor: ConstColors.darkWhite,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade600, width: 1.5),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
      ),
    );
  }

  Widget buildStepsSection({required Color backgroundColor}) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor.withOpacity(0.1),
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
                ConstStrings.Providing_educational_courses_for_adults_in_various_fields, false),
            const SizedBox(height: 25),
            buildStep(3, ConstStrings.Junior_Courses_Program,
                ConstStrings.Training_and_qualifying_children_with_educational_and_entertainment_programs, false),
            const SizedBox(height: 25),
            buildStep(4,ConstStrings.Volunteer_Program,
                ConstStrings.Aims_to_involve_volunteers_in_the_association_s_activities, false),
            const SizedBox(height: 25),
            buildStep(5, ConstStrings.Library_Program,
                ConstStrings.Providing_library_and_reading_services_for_all_groups, true),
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
                    color:
                    isActive ? activeColor : inactiveColor.withOpacity(0.7)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
