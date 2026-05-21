import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../views/studentlist.dart'; // Your Student model
import '../utils/face_utils.dart';  // Your hash & compare utils

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  _AttendancePageState createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  List<Student> students = [];
  List<String> markedToday = [];

  CameraController? cameraController;
  late FaceDetector faceDetector;
  bool isDetecting = false;
  Timer? autoCaptureTimer;

  @override
  void initState() {
    super.initState();

    // Load students
    students = StudentScreen.studentsList;

    // Initialize ML Kit face detector
    faceDetector = FaceDetector(
      options: FaceDetectorOptions(
        enableContours: false,
        enableClassification: false,
        performanceMode: FaceDetectorMode.accurate,
      ),
    );

    // Load today's attendance
    loadAttendance();

    // Start camera
    initCamera();
  }

  @override
  void dispose() {
    cameraController?.dispose();
    faceDetector.close();
    autoCaptureTimer?.cancel();
    super.dispose();
  }

  // --------------------------
  // Load and reset daily attendance
  // --------------------------
  Future<void> loadAttendance() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String today = DateTime.now().toString().substring(0, 10); // yyyy-MM-dd
    String? lastDate = prefs.getString("last_date");

    if (lastDate == null || lastDate != today) {
      markedToday = [];
      await prefs.setString("last_date", today);
      await prefs.setStringList("attendance", markedToday);
    } else {
      markedToday = prefs.getStringList("attendance") ?? [];
    }

    setState(() {});
  }

  Future<void> saveAttendance() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String today = DateTime.now().toString().substring(0, 10);

    await prefs.setStringList("attendance", markedToday);
    await prefs.setString("last_date", today);
  }

  // --------------------------
  // Initialize front camera
  // --------------------------
  Future<void> initCamera() async {
    final cameras = await availableCameras();
    final frontCam = cameras.firstWhere(
          (c) => c.lensDirection == CameraLensDirection.front,
    );

    cameraController = CameraController(
      frontCam,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await cameraController!.initialize();

    // Start automatic capture every 4 seconds
    autoCaptureTimer = Timer.periodic(const Duration(seconds: 4), (_) async {
      if (cameraController != null &&
          cameraController!.value.isInitialized &&
          !isDetecting) {
        captureAndDetect();
      }
    });

    setState(() {});
  }

  // --------------------------
  // Capture frame and detect
  // --------------------------
  void captureAndDetect() async {
    if (cameraController == null || !cameraController!.value.isInitialized) return;
    isDetecting = true;

    try {
      final XFile file = await cameraController!.takePicture();
      final Uint8List bytes = await file.readAsBytes();

      // Simple hash comparison (no InputImage, no write buffer)
      await detectStudentFromFrame(bytes);

    } catch (e) {
      debugPrint("Capture error: $e");
    }

    isDetecting = false;
  }

  // --------------------------
  // Match frame with student images
  // --------------------------
  Future<void> detectStudentFromFrame(Uint8List bytes) async {
    final detectedHash = FaceUtils.hashFromBytes(bytes);

    Student? matched;
    double bestScore = 0;

    for (var student in students) {
      final storedHash = FaceUtils.imageHash(File(student.imagePath));
      final score = FaceUtils.compareHash(detectedHash, storedHash);

      if (score > bestScore) {
        bestScore = score;
        matched = student;
      }
    }

    if (matched != null && bestScore > 0.7) {
      markPresent(matched);
    } else {
      _showSnack("Face not recognized");
    }
  }

  // --------------------------
  // Mark present (avoid duplication)
  // --------------------------
  void markPresent(Student student) async {
    if (!markedToday.contains(student.roll.toString())) {
      markedToday.add(student.roll.toString());
      await saveAttendance();
      _showSnack("${student.name} marked present ✓");
      setState(() {});
    }
    else {
      _showSnack("${student.name} is already present ");
    }
  }

  // --------------------------
  // Snackbar
  // --------------------------
  void _showSnack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // --------------------------
  // UI
  // --------------------------
  @override
  Widget build(BuildContext context) {
    double cameraSize = MediaQuery.of(context).size.width * 0.6;

    return Scaffold(
      appBar: AppBar(title: const Text("Attendance")),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Center(
            child: ClipOval(
              child: Container(
                width: cameraSize,
                height: cameraSize,
                color: Colors.black,
                child: cameraController != null &&
                    cameraController!.value.isInitialized
                    ? CameraPreview(cameraController!)
                    : const Center(child: CircularProgressIndicator()),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Today's Attendance",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: students.isEmpty
                ? const Center(child: Text("No students added yet"))
                : ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];
                final isPresent =
                markedToday.contains(student.roll.toString());
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 28,
                      backgroundImage:
                      FileImage(File(student.imagePath)),
                    ),
                    title: Text(student.name,
                        style:
                        const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                        "Roll: ${student.roll}\nDept: ${student.department}\nAge: ${student.age}"),
                    isThreeLine: true,
                    trailing: isPresent
                        ? const Icon(Icons.check_circle,
                        color: Colors.green)
                        : const Icon(Icons.close, color: Colors.grey),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}