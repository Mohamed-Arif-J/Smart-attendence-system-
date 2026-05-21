import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  final List<Map<String, String>> courses = const [
    {
      "title": "Data Structures",
      "desc": "Stacks, Queues, Linked Lists, Trees, Graphs"
    },
    {
      "title": "Operating Systems",
      "desc": "CPU Scheduling, Memory, Deadlocks, File Systems"
    },
    {
      "title": "DBMS",
      "desc": "SQL, Transactions, Normalization & Storage"
    },
    {
      "title": "Computer Networks",
      "desc": "Layers, Routing, Protocols, Security"
    },
    {
      "title": "Python Programming",
      "desc": "OOP, File Handling, Modules, Automation"
    },
    {
      "title": "Maths for CS",
      "desc": "Discrete Math, Probability, Linear Algebra"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Courses")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 16),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Icon(Icons.book_rounded, size: 32, color: Colors.blue),
              title: Text(
                courses[index]["title"]!,
                style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                courses[index]["desc"]!,
                style: const TextStyle(fontSize: 14),
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded),
            ),
          );
        },
      ),
    );
  }
}
