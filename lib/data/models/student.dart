import 'dart:convert';
import 'dart:ui';
class Student {
  String name;
  int age;
  String department;
  int roll;
  String imagePath;
  Rect faceBox;
  List<double> faceEmbedding;  // <-- NEW

  Student({
    required this.name,
    required this.age,
    required this.department,
    required this.roll,
    required this.imagePath,
    required this.faceBox,
    this.faceEmbedding = const [], // default empty
  });

  Map<String, dynamic> toJson() => {
    "name": name,
    "age": age,
    "department": department,
    "roll": roll,
    "imagePath": imagePath,
    "faceBox": {
      "left": faceBox.left,
      "top": faceBox.top,
      "right": faceBox.right,
      "bottom": faceBox.bottom,
    },
    "faceEmbedding": faceEmbedding,
  };

  factory Student.fromJson(Map<String, dynamic> json) => Student(
    name: json["name"],
    age: (json["age"] as num).toInt(),
    department: json["department"],
    roll: (json["roll"] as num).toInt(),
    imagePath: json["imagePath"],
    faceBox: Rect.fromLTRB(
      (json["faceBox"]["left"] as num).toDouble(),
      (json["faceBox"]["top"] as num).toDouble(),
      (json["faceBox"]["right"] as num).toDouble(),
      (json["faceBox"]["bottom"] as num).toDouble(),
    ),
    faceEmbedding: json["faceEmbedding"] != null
        ? List<double>.from(json["faceEmbedding"])
        : [],
  );
}
