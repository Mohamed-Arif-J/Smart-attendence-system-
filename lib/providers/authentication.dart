import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/models.dart';

class Auth {

  // REGISTER
  Future<void> register(
      BuildContext context,
      String username,
      String fullName,
      String phone,
      String email,
      String password,
      String confirmPassword,
      ) async {

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password Mismatch")),
      );
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();

    UserModel newUser = UserModel(
      username: username,
      fullName: fullName,
      email: email,
      phone: phone,
      password: password,
      profileUrl: "",
    );

    await prefs.setString('user', jsonEncode(newUser));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("DATA SAVED")),
    );

    Navigator.pushNamed(context, '/');
  }

  // LOGIN
  Future<void> loginUser(
      BuildContext context,
      String username,
      String password,
      ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? data = prefs.getString("user");
    if (data == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No user found")),
      );
      return;
    }

    UserModel user = UserModel.fromJson(jsonDecode(data));

    if (username == user.username && password == user.password) {
      await prefs.setBool("loggedIn", true);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Successful!")),
      );

      Navigator.pushNamed(context, '/Home');
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Invalid username or password")),
    );
  }

  // ✅ MERGED getUser() (from small version)
  Future<UserModel?> getUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? data = prefs.getString("user");
    if (data == null) return null;

    return UserModel.fromJson(jsonDecode(data));
  }
}
