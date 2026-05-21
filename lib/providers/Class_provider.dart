import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '/data/models/Class.dart';

class ClassStorage {
  static const String key = "savedClasses";

  static Future<void> saveClass(ClassModel classModel) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> classList = prefs.getStringList(key) ?? [];

    // Convert current class to JSON string
    classList.add(jsonEncode(classModel.toJson()));

    await prefs.setStringList(key, classList);
  }
  static Future<List<ClassModel>> getClasses() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> classList = prefs.getStringList(key) ?? [];
    return classList
        .map((e) => ClassModel.fromJson(jsonDecode(e)))
        .toList();
  }
}
