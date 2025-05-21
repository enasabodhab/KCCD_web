import 'package:flutter/material.dart';
import 'package:kccd_web/constant/colors.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../component/components.dart';
import 'Sponsorship Admin/SponsorshipAdminSidbarScreen.dart';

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

          const SizedBox(width: 100),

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
              validator: (val) => val!.isEmpty ? "كلمة المرور قصيرة" : null,
              textAlign: TextAlign.right,
            ),
          ),

          const SizedBox(height: 80),

          Center(
            child: SizedBox(
              width: 160, // تصغير عرض الزر هنا
              child: ElevatedButton(
                onPressed: () {
                  Navigat_To(context, SponsorshipAdminSidebarScreen());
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
