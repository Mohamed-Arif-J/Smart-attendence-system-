import 'package:flutter/material.dart';

class AddHoursScreen extends StatelessWidget {
  const AddHoursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Hours")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Select Date"),
            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.datetime,
              decoration: InputDecoration(
                hintText: "DD/MM/YYYY",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            Text("Hours Taken"),
            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.numberWithOptions(),
              decoration: InputDecoration(
                hintText: "Enter hours",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: Text("Save Hours"),
            ),
          ],
        ),
      ),
    );
  }
}
