// Created By Adhil, Akshay, Ajith -
import 'package:flutter/material.dart';
import '/const/constants.dart';
import 'package:loading_btn/loading_btn.dart';

class LoginButton extends StatelessWidget {
  final String text;
  final Future<void> Function() onPressed;

  const LoginButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return LoadingBtn(
      height: 60,
      borderRadius: 25,
      animate: true,
      color: AppConstants.btSubmit(context),
      width: MediaQuery.of(context).size.width * 0.10,
      loader: Container(
        padding: const EdgeInsets.all(10),
        width: 40,
        height: 40,
        child: const CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      ),
      child: Text(text),
      onTap: (startLoading, stopLoading, btnState) async {
        if (btnState == ButtonState.idle) {
          startLoading();
          await Future.delayed(Duration(seconds: 3));
          await onPressed();
          stopLoading();
        }
      },
    );
  }
}
