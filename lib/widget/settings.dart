// Created By Adhil, Akshay, Ajith
// Created on 25/11/2025
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../const/constants.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  final List<String> themeModes = ["Light", "Dark", "System"];
  late String selected;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<ThemeProvider>(context, listen: false);

    if (provider.themeMode == ThemeMode.light) selected = "Light";
    else if (provider.themeMode == ThemeMode.dark) selected = "Dark";
    else selected = "System";
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Container(
      color: AppConstants.bottomSheetBg(context), // FULL BACKGROUND FIX
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Theme Mode",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppConstants.textColor(context),
            ),
          ),

          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppConstants.border(context)),
              color: Theme.of(context).cardColor,
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selected,
                dropdownColor: Theme.of(context).cardColor,
                style: TextStyle(color: AppConstants.textColor(context)),
                items: themeModes.map((mode) {
                  return DropdownMenuItem(
                    value: mode,
                    child: Text(
                      mode,
                      style: TextStyle(color: AppConstants.textColor(context)),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => selected = value!);
                  themeProvider.updateTheme(value!);
                },
              ),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.btSubmit(context),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Save Theme",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
