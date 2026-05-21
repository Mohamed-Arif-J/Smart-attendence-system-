import 'package:flutter/material.dart';

class TimeTableScreen extends StatefulWidget {
  const TimeTableScreen({super.key});

  @override
  State<TimeTableScreen> createState() => _TimeTableScreenState();
}

class _TimeTableScreenState extends State<TimeTableScreen> {

  final List<String> days = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
  ];

  // Hardcoded CS Subjects for 6 Hours
  final List<String> csSubjects = [
    "Data Structures",
    "Computer Networks",
    "Operating Systems",
    "DBMS",
    "OOPS using Java",
    "Software Engineering"
  ];

  // Each day uses the same timetable
  late Map<String, List<String>> timetable;

  @override
  void initState() {
    super.initState();

    timetable = {
      for (var day in days) day: List.from(csSubjects)
    };
  }

  Widget buildDayCard(String day) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 15),
      child: ExpansionTile(
        title: Text(
          day,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        children: List.generate(6, (index) {
          return ListTile(
            leading: CircleAvatar(
              child: Text("${index + 1}"),
            ),
            title: Text(
              timetable[day]![index],
              style: const TextStyle(fontSize: 16),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("TimeTable"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: days.map((day) => buildDayCard(day)).toList(),
        ),
      ),
    );
  }
}
