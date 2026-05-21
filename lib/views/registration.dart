// created by Arif,visakh,shilpa
// created on 18/11/15
import 'package:flutter/material.dart';
import '../const/constants.dart';
import '../providers/Authentication.dart';
import '../widget/button.dart';
import '../widget/custom_text_field.dart';

class Register extends StatelessWidget {
  TextEditingController userName = TextEditingController();
  TextEditingController fullName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phoneNumber = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double Width = MediaQuery.of(context).size.width;
    if (Width < 600) {
      return mobileLayout(context);
    } else if (Width < 1200) {
      return tabletLayout(context);
    } else {
      return desktopLayout(context);
    }
  }

  Widget mobileLayout(context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstants.appbarBg(context),
        title: Text(
          "Register",
          style: TextStyle(color: AppConstants.textColor(context)),
        ),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height * 1,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppConstants.primaryColor(context), AppConstants.secondaryColor(context)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: RegistrationForm(context),
        ),
      ),
    );
  }

  Widget tabletLayout(context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstants.appbarBg(context),
        title: Text(
          "Register",
          style: TextStyle(color: AppConstants.textColor(context)),
        ),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height * 1,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppConstants.primaryColor(context), AppConstants.secondaryColor(context)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: Center(child: RegistrationForm(context)),
        ),
      ),
    );
  }

  Widget desktopLayout(context) {
    double Height=MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstants.appbarBg(context),
        title: Text(
          "Register",
          style: TextStyle(color: AppConstants.textColor(context)),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height * 1,
          width: MediaQuery.of(context).size.width*1,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppConstants.primaryColor(context), AppConstants.secondaryColor(context)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.width * 0.1,
              right: MediaQuery.of(context).size.width * 0.1,
              top: (Height<900)
                  ? MediaQuery.of(context).size.height * 0.01
                  : MediaQuery.of(context).size.height * 0.03,
              bottom: (Height<900)
                  ? MediaQuery.of(context).size.height * 0.01
                  : MediaQuery.of(context).size.height * 0.2,
            ),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.7,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.blueGrey, width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(29.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RegistrationForm(context),
                    SizedBox(width:(Height<900)
                        ? MediaQuery.of(context).size.width* 0.001
                        : MediaQuery.of(context).size.width* 0.001,),
                    Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage("/xpressImg_poster.png"),
                        ),
                        border: Border.all(color: Colors.white),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      width: (Height<900)
                        ? MediaQuery.of(context).size.width* 0.3
                        : MediaQuery.of(context).size.width* 0.4,
                      height:(Height<900)
                        ? MediaQuery.of(context).size.height * 0.2
                        : MediaQuery.of(context).size.height * 0.3,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget RegistrationForm(context) {
    double Width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: (Width < 1200)
              ? MediaQuery.of(context).size.height * 0.02
              : MediaQuery.of(context).size.height * 0.01,
        ),

        Text(
          "Register your account",
          style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.w500,
            color: AppConstants.textColor(context),
          ),
        ),

        SizedBox(
          height: (Width < 1200)
              ? MediaQuery.of(context).size.height * 0.02
              : MediaQuery.of(context).size.height * 0.01,
        ),

        // Username
        CustomInputField(
          label: "Username",
          hint: "Enter your username",
          controller: userName,
          icon: Icons.account_circle,
        ),

        SizedBox(
          height: (Width < 1200)
              ? MediaQuery.of(context).size.height * 0.02
              : MediaQuery.of(context).size.height * 0.01,
        ),
        CustomInputField(
          label: "Full Name",
          hint: "Enter your full name",
          controller: fullName,
          icon: Icons.badge,
        ),
        SizedBox(
          height: (Width < 1200)
              ? MediaQuery.of(context).size.height * 0.02
              : MediaQuery.of(context).size.height * 0.01,
        ),

        // Email
        CustomInputField(
          label: "Email",
          hint: "Enter your email",
          controller: email,
          icon: Icons.email,
          keyboardType: TextInputType.emailAddress,
        ),

        SizedBox(
          height: (Width < 1200)
              ? MediaQuery.of(context).size.height * 0.02
              : MediaQuery.of(context).size.height * 0.01,
        ),

        // Phone
        CustomInputField(
          label: "Mobile Number",
          hint: "Enter your mobile number",
          controller: phoneNumber,
          icon: Icons.phone,
          keyboardType: TextInputType.number,
        ),

        SizedBox(
          height: (Width < 1200)
              ? MediaQuery.of(context).size.height * 0.02
              : MediaQuery.of(context).size.height * 0.01,
        ),

        // Password
        CustomInputField(
          label: "Password",
          hint: "Enter your password",
          controller: password,
          icon: Icons.lock,
          obscure: true,
        ),

        SizedBox(
          height: (Width < 1200)
              ? MediaQuery.of(context).size.height * 0.02
              : MediaQuery.of(context).size.height * 0.01,
        ),

        // Confirm Password
        CustomInputField(
          label: "Confirm Password",
          hint: "Re-enter your password",
          controller: confirmPassword,
          icon: Icons.lock_outline,
          obscure: true,
        ),

        SizedBox(
          height: (Width < 1200)
              ? MediaQuery.of(context).size.height * 0.02
              : MediaQuery.of(context).size.height * 0.01,
        ),

        // Submit Button
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: (Width < 1200)
                  ? MediaQuery.of(context).size.width * 0.7
                  : MediaQuery.of(context).size.width * 0.35,
              height: MediaQuery.of(context).size.height * 0.05,
              child: LoginButton(
                text: "Submit",
                onPressed: () =>
                    Auth().register(
                  context,
                  userName.text,
                  fullName.text,
                  phoneNumber.text,
                  email.text,
                  password.text,
                  confirmPassword.text,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
