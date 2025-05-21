import 'package:flutter/material.dart';
import 'package:kccd_web/constant/colors.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/SponsorshipAdminFamiliesScreen.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/SponsorshipAdminSidbarScreen.dart';
import 'package:kccd_web/screens/Super%20Admin/SuperAdminAddAdmin1.dart';
import 'package:kccd_web/screens/loginScreen.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KCCD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
appBarTheme: AppBarTheme(
  iconTheme: IconThemeData(
    color: Colors.white
  ),
  // color: ConstColors.darkBlue,
  backgroundColor: ConstColors.darkBlue,
),
          primaryColor: Colors.blueGrey.shade800,
          scaffoldBackgroundColor: Colors.white,
          textTheme: TextTheme(
            bodyMedium: GoogleFonts.cairo(
              color: Colors.black ,
            ),//اللون الأساسي
            titleLarge: GoogleFonts.cairo(
              color: Colors.white ,
            ),//العناوين الكبيرة
            displaySmall:GoogleFonts.cairo(
              color: ConstColors.darkBlue ,
            ),// نص خاص بالتمييز أو الروابط
            labelLarge: GoogleFonts.cairo(
              color: ConstColors.orange ,
            ), // النصوص التنبيهية أو التحذيرية
         labelMedium:  GoogleFonts.cairo(
           color: ConstColors.orange ,
         ),
            labelSmall:  GoogleFonts.cairo(
              color: ConstColors.orange ,
            ),
            bodySmall:  GoogleFonts.cairo(
              color: ConstColors.orange ,
            ),
            bodyLarge:  GoogleFonts.cairo(
              color: ConstColors.orange ,
            ),

            titleSmall:  GoogleFonts.cairo(
              color: ConstColors.orange ,
            ),
          displayMedium:  GoogleFonts.cairo(
            color: ConstColors.orange ,
          ),
            displayLarge:  GoogleFonts.cairo(
              color: ConstColors.orange ,
            ),
            titleMedium:  GoogleFonts.cairo(
              color: ConstColors.orange ,
            ),
          ),


        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: ConstColors.orange, // لون النص داخل الأزرار
            textStyle: TextStyle(fontFamily: "RobotoCondensed", fontWeight: FontWeight.bold), // نوع الخط
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)), // شكل الأزرار
          ),
        ),
        useMaterial3: true,

      ),
      builder: (context, child) => ResponsiveBreakpoints.builder(

        child: child!,
        breakpoints: [
          const Breakpoint(start: 0, end: 450, name: MOBILE),
          const Breakpoint(start: 451, end: 800, name: TABLET),
          const Breakpoint(start: 801, end: 1920, name: DESKTOP),
        ],
      ),

      // home: SidebarScreen(),
      home: LoginScreen(),

    );
  }
}

