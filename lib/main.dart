import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/constant/colors.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/CompareFamilyInfoScreen.dart';
import 'package:kccd_web/screens/Library%20Admin/LibraryAdminHomeScreen.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/SponsorshipAdminFamiliesScreen.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/SponsorshipAdminSidbarScreen.dart';
import 'package:kccd_web/screens/Super%20Admin/AlertViewScreenSuperAdmin.dart';
import 'package:kccd_web/screens/Super%20Admin/SuperAdminAddAdmin1.dart';
import 'package:kccd_web/screens/Super%20Admin/SuperAdminGetAllAdmin.dart' show AdminManagementScreen;
import 'package:kccd_web/screens/Super%20Admin/SuperAdminHomeScreen.dart';
import 'package:kccd_web/screens/Volunteer%20Admin/VolunteerAdminSidbarScreen.dart';
import 'package:kccd_web/screens/Volunteer%20Admin/VolunteerAdminVolunteerProfileForRequestsScreen.dart';
import 'package:kccd_web/screens/Volunteer%20Admin/VolunteersAdminProfailVolunteerScreen.dart';
import 'package:kccd_web/screens/loginScreen.dart';
import 'package:kccd_web/shared/bloc_observer/bloc_observer.dart';
import 'package:kccd_web/shared/network/local/Cach_Helper/CacheHelper.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:google_fonts/google_fonts.dart';

import 'bloc/AddBook cubit/AddBookCubit.dart';
import 'bloc/AllSectionsLibrary/AllSectionsCubit.dart';
import 'bloc/GetAllVolunteerRequests cubit/GetAllVolunteerRequests_cubit.dart';
import 'bloc/GetAllVolunteers cubit/GetAllVolunteers_cubit.dart';
import 'bloc/GetProgrambyID cubit/GetProgrambyID_cubit.dart';
import 'bloc/login cubit/login_cubit.dart';

void main() {
  Bloc.observer = MyBlocObserver();
  DioHelper.init();
  CachHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [

        BlocProvider(create: (context) =>LoginCubit()),
          BlocProvider(create: (context) =>GetAllVolunteersCubit()),

    //    BlocProvider(create: (context) =>AllSectionsCubit()),

// في الشاشة الرئيسية أو في main.dart
        BlocProvider(
          create: (context) => AddBookCubit(),
        ),

      ],

      child: MaterialApp(
        title: 'KCCD',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: GoogleFonts.cairo().fontFamily,

          appBarTheme: AppBarTheme(
        titleTextStyle:  GoogleFonts.cairo(
      fontSize: 16,
      color: Colors.white,
        ),
        iconTheme: IconThemeData(
      color: Colors.white
        ),
        // color: ConstColors.darkBlue,
        backgroundColor: ConstColors.darkBlue,
      ),
            primaryColor: Colors.blueGrey.shade800,
            scaffoldBackgroundColor: Colors.white,
          checkboxTheme: CheckboxThemeData(
            fillColor: MaterialStateProperty.resolveWith((states) {
              if (states.contains(MaterialState.selected)) {
                return ConstColors.darkBlue; // ✅ لون الخلفية وقت التحديد
              }
              return Colors.white; // 🟦 لون الخلفية لما ما يكون محدد
            }),
            checkColor: MaterialStateProperty.all(Colors.white), // ✅ لون علامة الصح
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
              side: const BorderSide(color: Colors.grey), // حدود رمادية للمربع الفاضي
            ),
          ),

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
                color: ConstColors.darkBlue ,
              ), // النصوص التنبيهية أو التحذيرية
           labelMedium:  GoogleFonts.cairo(
             // color: ConstColors.darkBlue ,
           ),
              labelSmall:  GoogleFonts.cairo(
                // color: ConstColors.darkBlue ,
              ),
              bodySmall:  GoogleFonts.cairo(
                // color: ConstColors.darkBlue ,
              ),
              bodyLarge:  GoogleFonts.cairo(
                // color: ConstColors.darkBlue ,
              ),

              titleSmall:  GoogleFonts.cairo(
                // color: ConstColors.darkBlue ,
              ),
            displayMedium:  GoogleFonts.cairo(
              // color: ConstColors.darkBlue ,
            ),
              displayLarge:  GoogleFonts.cairo(
                // color: ConstColors.darkBlue ,
              ),
              titleMedium:  GoogleFonts.cairo(
                // color: ConstColors.darkBlue ,
              ),
            ),


          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: ConstColors.orange, // لون النص داخل الأزرار
              textStyle: TextStyle(fontFamily: "Cairo",
                  fontWeight: FontWeight.bold
              ), // نوع الخط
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


       // home: LoginScreen(),
      //  home: SponsorshipAdminSidebarScreen(),
       // home: LoginScreen(),
        //home: SponsorshipAdminSidebarScreen(),
         //home: VolunteerAdminSidbarScreen(),

       // home: LoginScreen(),
      //  home: SponsorshipAdminSidebarScreen(),
       home: LoginScreen(),
        // home: SponsorshipAdminSidebarScreen(),
        // home: LibraryAdminhomescreen(),
        // home: LibraryAdminhomescreen(),




      ),
    );
  }
}

