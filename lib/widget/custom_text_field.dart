// Created By Adhil, Akshay, Ajith - 20/11/2025
import 'package:flutter/material.dart';
import 'package:material_text_fields/material_text_fields.dart';
import 'package:material_text_fields/theme/material_text_field_theme.dart';

class CustomInputField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData icon;
  final bool obscure;
  final TextInputType keyboardType;
  final int? maxLength;
  final bool isUrlField;

  const CustomInputField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.obscure = false,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.isUrlField = false,
  });

  FilledOrOutlinedTextTheme get _greenTheme => FilledOrOutlinedTextTheme(
    fillColor: Colors.green.withAlpha(50),
    radius: 12,
    enabledColor: Colors.transparent,
    focusedColor: Colors.transparent,
    prefixIconColor: Colors.black54,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
  );

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return SizedBox(
      width: width < 1200 ? width * 0.9 : width * 0.35,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),

          MaterialTextField(
            controller: controller,
            hint: hint,
            obscureText: obscure,
            keyboardType:
            isUrlField ? TextInputType.url : keyboardType,
            maxLines: 1,
            maxLength: maxLength,
            prefixIcon: Icon(
              isUrlField ? Icons.link : icon,
              color: Colors.black54,
            ),
            theme: _greenTheme,
          ),
        ],
      ),
    );
  }
}
