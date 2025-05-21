import 'package:flutter/material.dart';

class SuperadminviewallProgram extends StatefulWidget {
  const SuperadminviewallProgram({Key? key}) : super(key: key);

  @override
  State<SuperadminviewallProgram> createState() => _SuperadminviewallProgramState();
}
class Program {
  final String title;
  final String description;
  final IconData icon;

  Program({required this.title, required this.description, required this.icon});
}
class _SuperadminviewallProgramState extends State<SuperadminviewallProgram> {
  final List<Program> programs = [
    Program(
      title: 'برنامج الكفالة',
      description: 'تقديم الدعم للطلبة المحتاجين لإكمال تعليمهم',
      icon: Icons.school,
    ),
    Program(
      title: 'برنامج دورات الكبار',
      description: 'توفير دورات تعليمية للكبار في مجالات متنوعة',
      icon: Icons.menu_book,
    ),
    Program(
      title: 'برنامج دورات الصغار',
      description: 'تدريب وتأهيل الأطفال ببرامج معرفية وترفيهية',
      icon: Icons.child_care,
    ),
    Program(
      title: 'برنامج المتطوعين',
      description: 'يهدف إلى إشراك المتطوعين في أنشطة الجمعية',
      icon: Icons.volunteer_activism,
    ),
    Program(
      title: 'برنامج المكتبة',
      description: 'توفير خدمات المكتبة والقراءة لكافة الفئات',
      icon: Icons.local_library,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe9f6f6),
      appBar: AppBar(
        backgroundColor: const Color(0xff306f76),
        title: const Text('برامج الجمعية', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: GridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          children: programs.map((program) => ProgramCard(program: program)).toList(),
        ),
      ),
    );
  }
}

class ProgramCard extends StatelessWidget {
  final Program program;

  const ProgramCard({super.key, required this.program});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(program.icon, size: 42, color: const Color(0xff306f76).withOpacity(0.7)),
          const SizedBox(height: 20),
          Text(
            program.title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            program.description,
            style: const TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const Spacer(),
          Row(
            children: const [
              Text('اقرأ المزيد', style: TextStyle(color: Color(0xff306f76), fontSize: 13)),
              SizedBox(width: 4),
              Icon(Icons.arrow_forward, color: Color(0xff306f76), size: 16),
            ],
          ),
        ],
      ),
    );
  }
}
