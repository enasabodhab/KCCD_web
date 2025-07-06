import 'package:flutter/material.dart';
import '../../Save_thing.dart';
import '../../constant/colors.dart';
import 'ProgramDetailsScreen.dart';

class SuperadminviewallProgram extends StatefulWidget {
  const SuperadminviewallProgram({Key? key}) : super(key: key);

  @override
  State<SuperadminviewallProgram> createState() => _SuperadminviewallProgramState();
}

class Program {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  Program({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class _SuperadminviewallProgramState extends State<SuperadminviewallProgram> {
  final List<Program> programs = [
    Program(
      title: 'برنامج المتطوعين',
      description: 'يهدف إلى إشراك المتطوعين في أنشطة الجمعية',
      icon: Icons.volunteer_activism,
      color: const Color(0xFFEA4335),
    ),
    Program(
      title: 'برنامج الكفالة',
      description: 'تقديم الدعم للطلبة المحتاجين لإكمال تعليمهم',
      icon: Icons.school,
      color: const Color(0xFF4285F4),
    ),
    Program(
      title: 'برنامج دورات الكبار',
      description: 'توفير دورات تعليمية للكبار في مجالات متنوعة',
      icon: Icons.menu_book,
      color: const Color(0xFF34A853),
    ),
    Program(
      title: 'برنامج دورات الصغار',
      description: 'تدريب وتأهيل الأطفال ببرامج معرفية وترفيهية',
      icon: Icons.child_care,
      color: const Color(0xFFFBBC05),
    ),
    Program(
      title: 'برنامج المكتبة',
      description: 'توفير خدمات المكتبة والقراءة لكافة الفئات',
      icon: Icons.local_library,
      color: const Color(0xFF673AB7),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.darkWhite,
      appBar: AppBar(
        backgroundColor: ConstColors.darkBlue,
        title: const Text(
          'برامج الجمعية ',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        elevation: 0,

        automaticallyImplyLeading: false,

        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SingleChildScrollView(
          child: Center(
            child: LayoutBuilder(
              builder: (context, constraints) {
                int crossAxisCount = (constraints.maxWidth / 280).floor();
                crossAxisCount = crossAxisCount < 1 ? 1 : crossAxisCount;
                double itemWidth = (constraints.maxWidth - (crossAxisCount - 1) * 36) / crossAxisCount;
          
                return SingleChildScrollView(
                  child:Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 36,
                    runSpacing: 36,
                    children: programs.asMap().entries.map((entry) {
                      int index = entry.key;
                      Program program = entry.value;

                      return SizedBox(
                        width: itemWidth,
                        child: ProgramCard(
                          program: program,
                          index: index, // مررنا الاندكس للكارد
                        ),
                      );
                    }).toList(),
                  ),

                  // Wrap(
                  //   alignment: WrapAlignment.center,
                  //   spacing: 36,
                  //   runSpacing: 36,
                  //   children: programs.map((program) => SizedBox(
                  //     width: itemWidth,
                  //     child: ProgramCard(program: program),
                  //   )).toList(),
                  // ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// class ProgramCard extends StatelessWidget {
//   final Program program;
//
//   const ProgramCard({super.key, required this.program});
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       color: Colors.white,
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ProgramDetailsScreen(program: program),
//             ),
//           );
//         },
//
//         splashColor: program.color.withOpacity(0.1),
//         highlightColor: program.color.withOpacity(0.05),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               CircleAvatar(
//                 radius: 28,
//                 backgroundColor: program.color.withOpacity(0.15),
//                 child: Icon(program.icon, size: 30, color: program.color),
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 program.title,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 10),
//               Text(
//                 program.description,
//                 style: const TextStyle(
//                   fontSize: 13,
//                   color: Colors.black54,
//                   height: 1.4,
//                 ),
//                 textAlign: TextAlign.center,
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(height: 14),
//               Text(
//                 'عرض المزيد',
//                 style: TextStyle(
//                   color: program.color,
//                   fontWeight: FontWeight.w600,
//                   fontSize: 14,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
class ProgramCard extends StatelessWidget {
  final Program program;
  final int index;

  const ProgramCard({super.key, required this.program, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          saveThing.program_Id= index+ 1 ;
          print('تم الضغط على العنصر رقم: ${saveThing.program_Id}');
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProgramDetailsScreen( ),
            ),
          );
        },
        splashColor: program.color.withOpacity(0.1),
        highlightColor: program.color.withOpacity(0.05),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: program.color.withOpacity(0.15),
                child: Icon(program.icon, size: 30, color: program.color),
              ),
              const SizedBox(height: 16),
              Text(
                program.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                program.description,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 14),
              Text(
                'عرض المزيد',
                style: TextStyle(
                  color: program.color,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
