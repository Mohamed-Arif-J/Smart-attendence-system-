// student_screen.dart
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';


// --------------------------------------------------
// STUDENT MODEL
// --------------------------------------------------
class Student {
  String name;
  int age;
  String department;
  int roll;
  String imagePath;

  Student({
    required this.name,
    required this.age,
    required this.department,
    required this.roll,
    required this.imagePath,
  });
}



// --------------------------------------------------
// CAMERA BOTTOM SHEET (Front camera)
// - safer: controller is disposed when sheet closes
// --------------------------------------------------
Future<String?> openCameraBottomSheet(BuildContext context) async {
  final cameras = await availableCameras();

  final frontCamera = cameras.firstWhere(
        (cam) => cam.lensDirection == CameraLensDirection.front,
    orElse: () => cameras[0],
  );

  final controller = CameraController(
    frontCamera,
    ResolutionPreset.high,
    enableAudio: false,
  );

  try {
    await controller.initialize();
  } catch (e) {
    // initialization failed
    controller.dispose();
    rethrow;
  }

  // We await the sheet and ensure controller is disposed regardless of how the sheet is closed.
  String? result;
  result = await showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
    ),
    builder: (context) {
      return WillPopScope(
        onWillPop: () async {
          // allow pop
          return true;
        },
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.85,
          child: Column(
            children: [
              const SizedBox(height: 15),
              Container(
                width: 70,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Capture Photo",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              ClipOval(
                child: SizedBox(
                  width: 320,
                  height: 320,
                  child: CameraPreview(controller),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () async {
                  try {
                    final pic = await controller.takePicture();
                    Navigator.pop(context, pic.path);
                  } catch (e) {
                    // Show error and keep sheet open
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Failed to capture image')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                ),
                child: const Text(
                  "CAPTURE",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.pop(context, null),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      );
    },
  );

  // ensure disposal
  try {
    await controller.dispose();
  } catch (_) {}

  return result;
}



// --------------------------------------------------
// SIMPLE IMAGE COMPARISON (for repeated face)
// - uses sampling (step) to avoid heavy full-byte loops
// --------------------------------------------------
Future<bool> isSameFace(String newImagePath, String existingImagePath,
    {int sampleStep = 100, double thresholdPercent = 90.0}) async {
  try {
    final Uint8List newBytes = await File(newImagePath).readAsBytes();
    final Uint8List oldBytes = await File(existingImagePath).readAsBytes();

    // If sizes are hugely different, consider not identical quickly
    if (newBytes.lengthInBytes < 1000 || oldBytes.lengthInBytes < 1000) {
      // images too small/unreliable -> fallback to length equality
      return newBytes.lengthInBytes == oldBytes.lengthInBytes;
    }

    // Choose step that is not bigger than length
    int step = sampleStep;
    if (step <= 0) step = 1;
    if (step > newBytes.lengthInBytes) step = (newBytes.lengthInBytes ~/ 10).clamp(1, newBytes.lengthInBytes);

    // compute matches by sampling every `step` bytes (safe and fast)
    int checks = 0;
    int matches = 0;
    int minLen = newBytes.lengthInBytes < oldBytes.lengthInBytes ? newBytes.lengthInBytes : oldBytes.lengthInBytes;

    for (int i = 0; i < minLen; i += step) {
      checks++;
      if (newBytes[i] == oldBytes[i]) matches++;
    }

    if (checks == 0) return false;
    double percent = (matches / checks) * 100.0;

    return percent >= thresholdPercent;
  } catch (e) {
    // reading or comparison failed — assume not same to avoid false blocks
    return false;
  }
}



// --------------------------------------------------
// STUDENT SCREEN
// --------------------------------------------------
class StudentScreen extends StatefulWidget {
  const StudentScreen({super.key});

  static List<Student> studentsList = [];

  @override
  State<StudentScreen> createState() => _StudentScreenState();
}



class _StudentScreenState extends State<StudentScreen> {
  List<Student> get studentList => StudentScreen.studentsList;

  final nameCtrl = TextEditingController();
  final ageCtrl = TextEditingController();
  final deptCtrl = TextEditingController();
  final rollCtrl = TextEditingController();

  String imagePath = "";

  // PICK IMAGE
  Future<void> pickImageFromCamera() async {
    try {
      String? imgPath = await openCameraBottomSheet(context);
      if (imgPath != null && mounted) {
        setState(() => imagePath = imgPath);
      }
    } catch (e) {
      // failed to open camera / initialize
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open camera')),
      );
    }
  }

  // ADD STUDENT WITH DUPLICATE CHECK (image-based)
  Future<void> addStudent() async {
    if (nameCtrl.text.isEmpty ||
        ageCtrl.text.isEmpty ||
        deptCtrl.text.isEmpty ||
        rollCtrl.text.isEmpty ||
        imagePath.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields + photo")),
      );
      return;
    }

    final int? roll = int.tryParse(rollCtrl.text);
    if (roll == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Roll must be a number")),
      );
      return;
    }

    // ROLL NO CHECK
    bool exists = studentList.any((s) => s.roll == roll);
    if (exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("This roll number already exists!"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // FACE CHECK against existing students
    for (var student in studentList) {
      bool same = await isSameFace(imagePath, student.imagePath,
          sampleStep: 150, thresholdPercent: 92.0);
      if (same) {
        // show a clear dialog when duplicate face detected
        if (!mounted) return;
        await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: Colors.white,
            title: const Text("Duplicate Face Detected ❗",
                style:
                TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            content: const Text(
                "This face already belongs to an existing student.\nCannot create another account."),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK", style: TextStyle(color: Colors.blue)),
              ),
            ],
          ),
        );
        return; // STOP adding
      }
    }

    // ADD STUDENT
    setState(() {
      studentList.add(Student(
        name: nameCtrl.text.trim(),
        age: int.parse(ageCtrl.text),
        department: deptCtrl.text.trim(),
        roll: roll,
        imagePath: imagePath,
      ));
      // clear fields
      nameCtrl.clear();
      ageCtrl.clear();
      deptCtrl.clear();
      rollCtrl.clear();
      imagePath = "";
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Student added successfully ✅")),
    );
  }

  // DELETE
  void deleteStudent(int index) {
    setState(() => studentList.removeAt(index));
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    ageCtrl.dispose();
    deptCtrl.dispose();
    rollCtrl.dispose();
    super.dispose();
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text("Student List", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickImageFromCamera,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.blueAccent, width: 3),
                  image: imagePath.isNotEmpty
                      ? DecorationImage(
                    image: FileImage(File(imagePath)),
                    fit: BoxFit.cover,
                  )
                      : null,
                ),
                child: imagePath.isEmpty
                    ? const Icon(Icons.camera_alt, size: 40, color: Colors.blueAccent)
                    : null,
              ),
            ),
            const SizedBox(height: 25),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: ageCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Age",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: deptCtrl,
              decoration: const InputDecoration(
                labelText: "Department",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: rollCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Roll No",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: addStudent,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 16),
              ),
              child: const Text(
                "ADD STUDENT",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 30),
            const Divider(thickness: 2),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: studentList.length,
              itemBuilder: (context, index) {
                final s = studentList[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 28,
                      backgroundImage: FileImage(File(s.imagePath)),
                    ),
                    title: Text(s.name),
                    subtitle: Text("Age: ${s.age} • Dept: ${s.department} • Roll: ${s.roll}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteStudent(index),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

