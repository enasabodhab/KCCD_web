import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/Save_thing.dart';
import 'package:kccd_web/constant/colors.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../bloc/login cubit/login_cubit.dart';
import '../bloc/login cubit/login_state.dart';
import '../component/components.dart';
import 'Sponsorship Admin/SponsorshipAdminSidbarScreen.dart';
import 'Super Admin/SuperAdminAddAdmin1.dart';
import 'Super Admin/SuperAdminHomeScreen.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';

import 'Volunteer Admin/VolunteerAdminSidbarScreen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isPassword = true;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth >= 800;

    return  BlocProvider(
      create: (BuildContext context) => LoginCubit(),
      child: BlocConsumer<LoginCubit,LoginState>(
        listener: (context, state){},
        builder: (context, state) {
          return  Scaffold(
            backgroundColor: Colors.white,
            body: Stack(
              children: [
                // Background with gradient
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: [
                        Colors.white,
                        ConstColors.lightBloue.withOpacity(0.1),
                      ],
                    ),
                  ),
                ),

                // Decorative circles
                Positioned(
                  top: -250,
                  right: -100,
                  child: Container(
                    width: screenWidth * 0.35,
                    height: screenWidth * 0.35,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [
                          ConstColors.orange.withOpacity(0.1),
                          ConstColors.orange.withOpacity(0),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -150,
                  left: -100,
                  child: Container(
                    width: screenWidth * 0.45,
                    height: screenWidth * 0.45,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [
                          ConstColors.darkBlue.withOpacity(0.1),
                          ConstColors.darkBlue.withOpacity(0),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),

                // Main content
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isWideScreen ? screenWidth * 0.1 : 20,
                      vertical: 20,
                    ),
                    child: SingleChildScrollView(
                      child: isWideScreen
                          ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Column(
                              children: [
                                Image.asset(
                                  "assets/images/img_1.png",
                                  width: screenWidth * 0.4,
                                  fit: BoxFit.contain,
                                ),
                                SizedBox(height: 20),
                                Text(
                                  "نظام إدارة جمعية الكسوة للثقافة والتنمية",
                                  style: GoogleFonts.tajawal(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: ConstColors.darkBlue,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ).animate().fadeIn(duration: 800.ms).slideX(begin: -0.3),
                          ),
                          SizedBox(width: isWideScreen ? 80 : 40),
                          Flexible(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: 500),
                              child: my_buildLoginForm(),
                            ),
                          ),
                        ],
                      )
                          : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 30),
                          Column(
                            children: [
                              Image.asset(
                                "assets/images/img_1.png",
                                width: screenWidth * 0.7,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(height: 20),
                              Text(
                                "نظام إدارة الجمعية الخيرية",
                                style: GoogleFonts.tajawal(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: ConstColors.darkBlue,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ).animate().fadeIn(duration: 600.ms).scale(),
                          SizedBox(height: 40),
                          ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: 400),
                            child: my_buildLoginForm(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Loading indicator
                if (isLoading)
                  Container(
                    color: Colors.black.withOpacity(0.4),
                    child: Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(ConstColors.orange),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget my_buildLoginForm() {
    return BlocConsumer<LoginCubit,LoginState>(
      listener: (context, state)  {
        if (state is LoginSuccessState){
          showTopLeftSnackbar(context, state.loginModel.message);

          print(state.loginModel.message);
          saveThing.token=state.loginModel.token;
          Navigat_To(context, VolunteerAdminSidbarScreen());

          // if(state.loginModel.role.RoleID==1){
          //   Navigat_To(context, Superadminhomescreen());
          //   print(state.loginModel.message);
          //   print(state.loginModel.message);
          //   print(state.loginModel.message);
          //   print(state.loginModel.message);
          //
          //
          // }

        }else  if (state is LoginErrorState){
          print("Error message :"+state.error);
          // print('error');
          // print('error');
          // print('error');
          // print(state.loginModel.message);
          // print(state.loginModel.message);
          // print(state.loginModel.message);
          showTopLeftSnackbar(context,state.error, isError: true);


        }
      },
      builder: (context, state) {
        return  Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Icon(
                      Icons.lock_person,
                      size: 60,
                      color: ConstColors.orange,
                    ),
                  ),
                  SizedBox(height: 20),

                  Text(
                    ConstStrings.loginTitle,
                    style: GoogleFonts.tajawal(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: ConstColors.darkBlue,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    "الرجاء إدخال بيانات الاعتماد للوصول إلى حسابك",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 30),

                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: TextFormField(
                      controller: emailController,
                      textAlign: TextAlign.right,
                      decoration: InputDecoration(
                        labelText: ConstStrings.enterYourEmail,
                        labelStyle: TextStyle(color: Colors.grey.shade600),
                        prefixIcon: Icon(Icons.email, color: ConstColors.orange),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: ConstColors.orange, width: 2),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                      ),
                      validator: (val) => val!.isEmpty ? "لا يجب أن يكون البريد فارغاً" : null,
                    ),
                  ),

                  SizedBox(height: 20),

                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: TextFormField(
                      controller: passwordController,
                      obscureText: isPassword,
                      textAlign: TextAlign.right,
                      decoration: InputDecoration(
                        labelText: ConstStrings.enterYourPassword,
                        labelStyle: TextStyle(color: Colors.grey.shade600),
                        prefixIcon: Icon(Icons.lock, color: ConstColors.orange),
                        suffixIcon: IconButton(
                          icon: Icon(
                            isPassword ? Icons.visibility : Icons.visibility_off,
                            color: Colors.grey,
                          ),
                          onPressed: () => setState(() => isPassword = !isPassword),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: ConstColors.orange, width: 2),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) return "يرجى إدخال كلمة المرور";
                        if (val.length < 5) return "كلمة المرور يجب أن تكون 5أحرف على الأقل";
                        return null;
                      },
                    ),
                  ),

                  SizedBox(height: 30),

                  // ElevatedButton(
                  //   onPressed: isLoading
                  //       ? null
                  //       : () async {
                  //     if (formKey.currentState!.validate()) {
                  //       setState(() => isLoading = true);
                  //       await Future.delayed(Duration(seconds: 1));
                  //
                  //       final password = passwordController.text;
                  //       setState(() => isLoading = false);
                  //
                  //       if (password == '111111') {
                  //         Navigat_To(context, SponsorshipAdminSidebarScreen());
                  //       } else if (password == '222222') {
                  //         Navigat_To(context, Superadminhomescreen());
                  //
                  //       } else {
                  //         ScaffoldMessenger.of(context).showSnackBar(
                  //           SnackBar(
                  //             content: Text("كلمة المرور غير صحيحة"),
                  //             backgroundColor: Colors.red.shade600,
                  //             behavior: SnackBarBehavior.floating,
                  //             shape: RoundedRectangleBorder(
                  //               borderRadius: BorderRadius.circular(10),
                  //             ),
                  //           ),
                  //         );
                  //       }
                  //     }
                  //   },
                  //   style: ElevatedButton.styleFrom(
                  //     backgroundColor: ConstColors.orange,
                  //     foregroundColor: Colors.white,
                  //     padding: EdgeInsets.symmetric(vertical: 16),
                  //     elevation: 4,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(10),
                  //     ),
                  //     shadowColor: ConstColors.orange.withOpacity(0.3),
                  //   ),
                  //   child: isLoading
                  //       ? SizedBox(
                  //     height: 20,
                  //     width: 20,
                  //     child: CircularProgressIndicator(
                  //       strokeWidth: 2,
                  //       valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  //     ),
                  //   )
                  //       : Text(
                  //     ConstStrings.loginTitle,
                  //     style: TextStyle(
                  //       fontSize: 16,
                  //       fontWeight: FontWeight.bold,
                  //     ),
                  //   ),
                  // ),
                  ConditionalBuilder(
                    condition: state is! LoginLodingState,
                    builder: (context) => ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          LoginCubit.get(context).login(
                            email: emailController.text,
                            password: passwordController.text,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ConstColors.orange,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        shadowColor: ConstColors.orange.withOpacity(0.3),
                      ),
                      child: Text(
                        ConstStrings.loginTitle,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    fallback: (context) => Center(
                      child: CircularProgressIndicator(
                        color: ConstColors.orange,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }


}
