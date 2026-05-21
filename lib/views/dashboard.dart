import 'package:flutter/material.dart';
import '../providers/Authentication.dart';
class Dashboard extends StatelessWidget {
  TextEditingController userName=TextEditingController();
  TextEditingController email=TextEditingController();
  TextEditingController phoneNumber=TextEditingController();
  TextEditingController password=TextEditingController();
  TextEditingController confirmPassword=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Placeholder(
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.redAccent[200],
            title: Text("Dashboard", style: TextStyle(color: Colors.white)),
          ),
          body: Container(
            height: MediaQuery
                .of(context)
                .size
                .height * 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.redAccent, Colors.lightBlueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SingleChildScrollView(

            ),
          ),
        ),
      ),
    );
  }
}
