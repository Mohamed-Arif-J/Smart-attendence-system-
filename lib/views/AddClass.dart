// created by arif,viskah,shilpa
//created on 22/11/25

import 'package:flutter/material.dart';
import '/data/models/Class.dart';
import '/providers/Class_provider.dart';

class AddClassScreen extends StatefulWidget {
  const AddClassScreen({super.key});

  @override
  State<AddClassScreen> createState() => _AddClassScreenState();
}

class _AddClassScreenState extends State<AddClassScreen> {
  TextEditingController classNameController = TextEditingController();
  List<ClassModel> savedClasses = [];

  @override
  void initState() {
    super.initState();
    loadClasses();
  }

  void loadClasses() async {
    savedClasses = await ClassStorage.getClasses();
    setState(() {});
  }

  void saveClass() async {
    String className = classNameController.text.trim();

    if (className.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Enter class name")));
      return;
    }

    ClassModel newClass = ClassModel(className: className);

    await ClassStorage.saveClass(newClass);
    classNameController.clear();

    loadClasses(); // refresh the list

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Class Saved Successfully")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Class")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Input box
            TextField(
              controller: classNameController,
              decoration: const InputDecoration(
                labelText: "Class Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Add button
            ElevatedButton(
              onPressed: saveClass,
              child: const Text("Save Class"),
            ),

            const SizedBox(height: 30),

            const Text(
              "Saved Classes:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // Class List
            Expanded(
              child: savedClasses.isEmpty
                  ? const Center(
                child: Text(
                  "No classes added yet",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
                  : ListView.builder(
                itemCount: savedClasses.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      title: Text(savedClasses[index].className),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
