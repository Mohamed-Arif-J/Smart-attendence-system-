// Created By Adhil, Akshay, Ajith -
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/models.dart';
import '../widget/button.dart';
import '../widget/edit_profile.dart';
import '../widget/settings.dart';
import '../providers/theme_provider.dart';
import '../const/constants.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  String fullName = "";
  String username = "";
  String email = "";
  String phone = "";
  String? profileUrl;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? isLoggedIn = prefs.getBool("loggedIn");

    if (isLoggedIn != true) {
      setState(() {
        fullName = "";
        username = "";
        email = "";
        phone = "";
        profileUrl = null;
      });
      return;
    }

    String? data = prefs.getString("user");
    if (data != null) {
      UserModel user = UserModel.fromJson(jsonDecode(data));
      setState(() {
        username = user.username;
        fullName = user.fullName;
        email = user.email;
        phone = user.phone;
        profileUrl = user.profileUrl;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),

            // Profile Image
            CircleAvatar(
              radius: 65,
              backgroundColor: Colors.grey.shade400,
              backgroundImage: (profileUrl != null && profileUrl!.isNotEmpty)
                  ? NetworkImage(profileUrl!)
                  : null,
              child: (profileUrl == null || profileUrl!.isEmpty)
                  ? const Icon(Icons.person, size: 80)
                  : null,
            ),

            const SizedBox(height: 30),

            // Edit Profile Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: () async {
                    await showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) {
                        return AnimatedPadding(
                          padding: MediaQuery.of(context).viewInsets,
                          duration: const Duration(milliseconds: 250),
                          child: Center(
                            child: Container(
                              width: 600,
                              height: MediaQuery.of(context).size.height * 0.80,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(25),
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: SingleChildScrollView(
                                        child: EditProfileWidget(),
                                      ),
                                    ),
                                    const SizedBox(height: 10),

                                    SizedBox(
                                      width: double.infinity,
                                      height: 55,
                                      child: LoginButton(
                                        text: "Save",
                                        onPressed: () async {
                                          await EditProfileWidget.saveFromOutside();
                                          Navigator.pop(context);
                                          await loadUser();

                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                                content: Text("Profile updated successfully!")),
                                          );
                                        },
                                      ),
                                    ),

                                    const SizedBox(height: 20),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },

                  child: const Text(
                    "Edit Profile",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // FIXED ICON COLORS BELOW
            buildOption(Icons.account_circle, "Username: $username", Colors.blue),
            buildOption(Icons.badge, "Full Name: $fullName", Colors.blue), // badge restored
            buildOption(Icons.email, "Email: $email", Colors.blue),
            buildOption(Icons.phone, "Phone: $phone", Colors.blue),

            buildOptionButton(Icons.settings, "Settings", () {
              _openSettingsBottomSheet(context);
            }),

            // Logout
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout", style: TextStyle(color: Colors.red)),
              onTap: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                await prefs.setBool("loggedIn", false);
                Navigator.pushNamed(context, '/');
              },
            ),
          ],
        ),
      ),
    );
  }

  // FIXED: ICON COLOR RESTORED
  Widget buildOption(IconData icon, String title, Color color) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: color),
          title: Text(title, style: TextStyle(color: AppConstants.textColor(context))),
        ),
        const Divider(height: 1),
      ],
    );
  }

  Widget buildOptionButton(IconData icon, String title, VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.blue),
          title: Text(title, style: TextStyle(color: AppConstants.textColor(context))),
          onTap: onTap,
        ),
        const Divider(height: 1),
      ],
    );
  }

  // FIXED SETTINGS BOTTOM SHEET (FULL BLACK/LIGHT)
  void _openSettingsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,

      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.40,
          minChildSize: 0.25,
          maxChildSize: 0.75,

          builder: (_, controller) {
            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor, // FULL DARK / LIGHT FIXED
                borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
              ),

              child: ListView(
                controller: controller,
                children: const [
                  ThemeBottomSheet(), // uses theme automatically
                ],
              ),
            );
          },
        );
      },
    );
  }
}
