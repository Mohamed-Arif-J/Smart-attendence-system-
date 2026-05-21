// created by arif,visakh and shilpa
import 'package:flutter/material.dart';
import '/views/AddClass.dart';
import '/views/Addhours.dart';
import '/views/Assignment.dart';
import '/views/Courses.dart';
import '/views/Registration.dart';
import '/views/Timetable.dart';
import '/views/login.dart';
import '/views/studentlist.dart';
import '/widget/bottomnavigation.dart';
class Routes{
  static Map<String,WidgetBuilder>route={
    '/': (context) =>Login(),
    '/Register': (context) =>Register(),
    '/Home': (context) => MyBottomNavBarApp(),
    '/total_list':(context) =>StudentScreen(),
    '/addClass': (context) => AddClassScreen(),
    '/courses': (context) => CoursesScreen(),
    '/assignments': (context) => AssignmentsScreen(),
    '/addHours': (context) => AddHoursScreen(),
    '/timetable': (context) => TimeTableScreen(),

  };
}
