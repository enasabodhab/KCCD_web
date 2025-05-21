import 'package:flutter/material.dart';
import 'package:kccd_web/constant/colors.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../component/components.dart';
// import '../component/dialog_component.dart' show showCustomDialog;
import 'Sponsorship Admin/SponsorshipAdminSidbarScreen.dart';
import 'Super Admin/SuperAdminAddAdmin1.dart';
import 'Super Admin/SuperAdminHomeScreen.dart';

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

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth >= 800;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: -250,
            right: -100,
            child: buildCircle(screenWidth * 0.35, Colors.grey[400]!),
          ),
          Positioned(
            bottom: -150,
            left: -100,
            child: buildCircle(screenWidth * 0.45, Colors.grey[400]!),
          ),
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isWideScreen ? 100 : 20),
              child: SingleChildScrollView(
                child: isWideScreen
                    ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: buildIllustration(screenWidth * 0.4)
                          .animate()
                          .fadeIn(duration: 800.ms)
                          .slideX(begin: -0.3),
                    ),
                    const SizedBox(width: 100),
                    Expanded(
                      child: buildLoginForm()
                          .animate()
                          .fadeIn(duration: 800.ms)
                          .slideX(begin: 0.3),
                    ),
                  ],
                )
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 50),
                    buildIllustration(screenWidth * 0.7)
                        .animate()
                        .fadeIn(duration: 600.ms)
                        .scale(),
                    const SizedBox(height: 30),
                    buildLoginForm()
                        .animate()
                        .fadeIn(duration: 800.ms)
                        .slideY(begin: 0.2),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        shape: BoxShape.circle,
      ),
    );
  }

  Widget buildIllustration(double width) {
    return Column(
      children: [
        Image.asset(
          "assets/images/img_1.png",
          width: width,
        ),
      ],
    );
  }

  Widget buildLoginForm() {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            ConstStrings.loginTitle,
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: ConstColors.darkBlue,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),

          Directionality(
            textDirection: TextDirection.rtl,
            child: buildTextField(
              controller: emailController,
              label: ConstStrings.enterYourEmail,
              icon: Icons.email,
              validator: (val) => val!.isEmpty ? "لا يجب أن يكون البريد فارغاً" : null,
              textAlign: TextAlign.right,
            ),
          ),

          const SizedBox(height: 20),

          Directionality(
            textDirection: TextDirection.rtl,
            child: buildTextField(
              controller: passwordController,
              label: ConstStrings.enterYourPassword,
              icon: Icons.lock,
              obscure: isPassword,
              suffixIcon: IconButton(
                icon: Icon(
                  isPassword ? Icons.visibility : Icons.visibility_off,
                  color: Colors.grey,
                ),
                onPressed: () => setState(() => isPassword = !isPassword),
              ),
              validator: (val) {
                if (val == null || val.isEmpty) return "يرجى إدخال كلمة المرور";
                if (val.length < 6) return "كلمة المرور يجب أن تكون 6 أحرف على الأقل";
                return null;
              },
              textAlign: TextAlign.right,
            ),
          ),

          const SizedBox(height: 80),

          Center(
            child: SizedBox(
              width: 160,
              child: ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    final password = passwordController.text;

                    if (password == '111111') {
                      Navigat_To(context, SponsorshipAdminSidebarScreen());
                    } else if (password == '222222') {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Dialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: Container(
                              width: 350, // ✅ عرض أصغر
                              height: 280, // ✅ ارتفاع أصغر
                              padding: const EdgeInsets.all(20),
                              child: Directionality(
                                textDirection: TextDirection.rtl,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const Text(
                                      "تعيين المدراء للبرامج",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: ConstColors.darkBlue,
                                      ),
                                    ),
                                    const Divider(thickness: 2),
                                    const SizedBox(height: 20),
                                    const Text(
                                      "  عزيزي كما نعلم أن الجمعية لها خمسة برامح وكل برنامج له مدير حيث يمكنك تعيين المدراء الان ويمكن تعينها لاحقا ، إذا أردت تعيينه الآن اضغط التالي!",
                                      style: TextStyle(fontSize: 15),
                                      textAlign: TextAlign.center,
                                    ),
                                    const Spacer(),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        ElevatedButton.icon(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            Navigat_To(context, Superadminhomescreen());
                                          },
                                          icon: const Icon(Icons.undo, color: Colors.white),
                                          label: const Text(" لاحقا", style: TextStyle(color: Colors.white)),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: ConstColors.orange,
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                          ),
                                        ),
                                        ElevatedButton.icon(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            Navigat_To(context, AddAdmin1());
                                          },
                                          icon: const Icon(Icons.arrow_forward, color: Colors.white),
                                          label: const Text("التالي", style: TextStyle(color: Colors.white)),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: ConstColors.orange,
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
;
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("كلمة المرور غير صحيحة")),
                      );
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ConstColors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  ConstStrings.loginTitle,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
