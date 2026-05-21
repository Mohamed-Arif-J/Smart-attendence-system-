import 'package:flutter/material.dart';
import '/views/Attendence.dart';
import '../views/profile.dart';
import '../views/report.dart';
import '/views/home.dart';
import '/views/studentlist.dart';
import '/const/constants.dart';

class MyBottomNavBarApp extends StatefulWidget {
  @override
  _MyBottomNavBarAppState createState() => _MyBottomNavBarAppState();
}

class _MyBottomNavBarAppState extends State<MyBottomNavBarApp> {
  int _selectedIndex = 0;
  List<Student> students = [];

  static final List<Widget> _widgetOptions = <Widget>[
    Home(),
    StudentScreen(),
    AttendancePage(),
    AttendanceReportPage(),
    ProfileView(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: _widgetOptions[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        backgroundColor: Theme.of(context).colorScheme.secondary,  // Theme based

        selectedItemColor: AppConstants.primaryColor(context),
        unselectedItemColor: isDark ? Colors.white70 : Colors.black54,

        currentIndex: _selectedIndex,
        onTap: _onItemTapped,

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'List',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt_outlined),
            label: 'Scan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
