import 'package:classwork3/pages/buttom_Screen/area_of_circle.dart';
import 'package:classwork3/pages/buttom_Screen/arthemectic_page.dart';
import 'package:classwork3/pages/buttom_Screen/simple_interest.dart';
import 'package:classwork3/pages/buttom_Screen/student_details.dart';

import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  final List<Widget> lstBottomScreen = [
    AreaOfCirclePage(),
    SimpleInterestPage(),
    StudentDetailsPage(),
    ArithmeticPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: 'Circle'),
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: 'Interest'),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Student'),

          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
        ],
        backgroundColor: Colors.amber,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
