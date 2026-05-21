// Created By Adhil, Akshay, Ajith -


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../const/constants.dart';
import '../widget/custom_text_field.dart';
import '../data/models/models.dart';

late _EditProfileWidgetState currentState;

class EditProfileWidget extends StatefulWidget {
  const EditProfileWidget({super.key});

  @override
  State<EditProfileWidget> createState() => _EditProfileWidgetState();

  // REAL STATIC METHOD
  static Future<void> saveFromOutside() async {
    await currentState.saveProfile();
  }
}

class _EditProfileWidgetState extends State<EditProfileWidget> {
  TextEditingController name = TextEditingController();
  TextEditingController username = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController profileUrl = TextEditingController();

  String? imageUrl;

  @override
  void initState() {
    super.initState();
    currentState = this;
    loadUser();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("user");

    if (data != null) {
      UserModel user = UserModel.fromJson(jsonDecode(data));

      setState(() {
        username.text = user.username;
        name.text = user.fullName;
        email.text = user.email;
        phone.text = user.phone;
        password.text = "";
        imageUrl = user.profileUrl;
      });
    }
  }

  Future<void> saveProfile() async {
    final prefs = await SharedPreferences.getInstance();

    String? data = prefs.getString("user");
    UserModel? oldUser = data != null ? UserModel.fromJson(jsonDecode(data)) : null;

    UserModel updated = UserModel(
      username: username.text,
      fullName: name.text,
      email: email.text,
      phone: phone.text,
      password: password.text.isEmpty ? oldUser?.password ?? "" : password.text,
      profileUrl: imageUrl,
    );

    await prefs.setString("user", jsonEncode(updated));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor, // ⭐ Theme supported
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 15),

            // ⭐ Close Button
            Align(
              alignment: Alignment.topRight,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.close,
                  size: 28,
                  color: AppConstants.textColor(context),
                ),
              ),
            ),

            editProfileForm(context),
          ],
        ),
      ),
    );
  }

  Widget editProfileForm(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    final fieldWidth = (width < 1200) ? width * 0.70 : width * 0.35;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 10),

        Text(
          "Edit Your Details",
          style: AppTextStyle.heading(context), // ⭐ Theme-based heading
        ),

        const SizedBox(height: 25),

        Center(
          child: Stack(
            children: [
              CircleAvatar(
                radius: 55,
                backgroundColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade800
                    : Colors.grey.shade300,
                backgroundImage: (imageUrl != null && imageUrl!.isNotEmpty)
                    ? NetworkImage(imageUrl!)
                    : null,
                child: (imageUrl == null || imageUrl!.isEmpty)
                    ? Icon(
                  Icons.person,
                  size: 60,
                  color: AppConstants.icons(context),
                )
                    : null,
              ),

              Positioned(
                right: 0,
                bottom: 0,
                child: InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: Theme.of(context).cardColor, // ⭐ Theme dialog
                        title: Text(
                          "Update Profile Image URL",
                          style: AppTextStyle.body(context),
                        ),
                        content: TextField(
                          controller: profileUrl,
                          decoration: InputDecoration(
                            prefixIcon: Icon(
                              Icons.link,
                              color: AppConstants.icons(context),
                            ),
                            hintText: "Enter image URL",
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Cancel"),
                          ),
                          ElevatedButton(
                            onPressed: () async {
                              Navigator.pop(context);

                              setState(() {
                                imageUrl = profileUrl.text;
                              });

                              final prefs = await SharedPreferences.getInstance();
                              String? data = prefs.getString("user");

                              if (data != null) {
                                UserModel user =
                                UserModel.fromJson(jsonDecode(data));
                                user.profileUrl = imageUrl;
                                prefs.setString("user", jsonEncode(user));
                              }

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Profile picture updated"),
                                ),
                              );
                            },
                            child: const Text("Save"),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.deepPurple,
                    child: Icon(Icons.edit, color: Colors.white, size: 18),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),

        _buildField(context, "Username", "Enter your username", username, Icons.account_circle, fieldWidth),
        _buildField(context, "Email", "Enter your email", email, Icons.email, fieldWidth),
        _buildField(context, "Full Name", "Enter your full name", name, Icons.badge, fieldWidth),
        _buildField(context, "Phone Number", "Enter your number", phone, Icons.phone, fieldWidth),
        _buildField(context, "Password", "Enter new password", password, Icons.lock, fieldWidth, obscure: true),

        const SizedBox(height: 25),
      ],
    );
  }

  Widget _buildField(
      BuildContext context,
      String label,
      String hint,
      TextEditingController controller,
      IconData icon,
      double width, {
        bool obscure = false,
      }) {
    return SizedBox(
      width: width,
      child: CustomInputField(
        label: label,
        hint: hint,
        controller: controller,
        obscure: obscure,
        icon: icon,
      ),
    );
  }
}
