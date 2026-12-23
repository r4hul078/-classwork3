import 'package:flutter_for_college/pages/area_of_circle_page.dart';
import 'package:flutter_for_college/pages/arithmetic_page.dart';
import 'package:flutter_for_college/pages/si_page.dart';
import 'package:flutter_for_college/pages/student_detail_page.dart';
import 'package:material_ui/material_ui.dart';

class Dashboard2Page extends StatefulWidget {
  const Dashboard2Page({super.key});

  @override
  State<Dashboard2Page> createState() => _Dashboard2PageState();
}

class _Dashboard2PageState extends State<Dashboard2Page> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    const AreaOfCirclePage(),
    const ArithmeticPage(),
    const SiPage(),
    const StudentDetailPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: SizedBox.shrink(),
            label: 'Area',
          ),
          BottomNavigationBarItem(
            icon: SizedBox.shrink(),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(
            icon: SizedBox.shrink(),
            label: 'SI',
          ),
          BottomNavigationBarItem(
            icon: SizedBox.shrink(),
            label: 'Student',
          ),
        ],
      ),
    );
  }
}
