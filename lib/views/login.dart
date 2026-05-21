// created by arif, viskah and shilpa. - 20/11/2025
import 'package:flutter/material.dart';
import '../const/constants.dart';
import '../providers/Authentication.dart';
import 'package:material_text_fields/theme/material_text_field_theme.dart';
import '../widget/button.dart';
import '../widget/custom_text_field.dart';

class Login extends StatelessWidget {
  Login({super.key});

  final TextEditingController userName = TextEditingController();
  final TextEditingController password = TextEditingController();

  FilledOrOutlinedTextTheme get _greenTheme => FilledOrOutlinedTextTheme(
    fillColor: Colors.green.withAlpha(50),
    radius: 12,
    enabledColor: Colors.transparent,
    focusedColor: Colors.transparent,
    prefixIconColor: Colors.black54,
    contentPadding:
    const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
  );

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    if (width < 600) return mobileLayout(context);
    if (width < 1200) return tabletLayout(context);
    return desktopLayout(context);
  }

  // ---------------- MOBILE ---------------- //
  Widget mobileLayout(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstants.appbarBg(context),
        title:
        Text("Sign in", style: TextStyle(color: AppConstants.textColor(context))),
      ),
      body: _backgroundWrapper(
        context,
        child: loginForm(context),
      ),
    );
  }

  // ---------------- TABLET ---------------- //
  Widget tabletLayout(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstants.appbarBg(context),
        title:
        Text("Sign in", style: TextStyle(color: AppConstants.textColor(context))),
      ),
      body: _backgroundWrapper(
        context,
        child: loginForm(context),
      ),
    );
  }

  // ---------------- DESKTOP ---------------- //
  Widget desktopLayout(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstants.appbarBg(context),
        title:
        Text("Sign in", style: TextStyle(color: AppConstants.textColor(context))),
      ),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          decoration: _gradient(context),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.10,
              vertical: MediaQuery.of(context).size.height * 0.12,
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.blueGrey, width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    Expanded(child: loginForm(context)),
                    const SizedBox(width: 24),

                    // FIXED IMAGE
                    ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: Container(
                        width: width * 0.35,
                        height: MediaQuery.of(context).size.height * 0.60,
                        child: Image.asset(
                          "xpressImg_poster.png",
                          fit: BoxFit.cover,
                        ),
                      ),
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

  // ---------------- BACKGROUND ---------------- //
  Widget _backgroundWrapper(BuildContext context, {required Widget child}) {
    return Container(
      height: MediaQuery.of(context).size.height,
      decoration: _gradient(context),
      child: SingleChildScrollView(child: Center(child: child)),
    );
  }

  // FIXED — Now accepts context
  BoxDecoration _gradient(BuildContext context) {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [
          AppConstants.primaryColor(context),
          AppConstants.secondaryColor(context),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    );
  }

  // ---------------- LOGIN FORM ---------------- //
  Widget loginForm(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    final fieldWidth = (width < 1200) ? width * 0.7 : width * 0.35;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.07),

        Text(
          "Welcome back",
          style: TextStyle(
            fontSize: 45,
            fontWeight: FontWeight.w500,
            color: AppConstants.textColor(context),
          ),
        ),

        SizedBox(height: MediaQuery.of(context).size.height * 0.06),

        // Username
        SizedBox(
          width: fieldWidth,
          child: CustomInputField(
            label: "Username",
            hint: "Enter your Username",
            icon: Icons.account_circle,
            controller: userName,
            obscure: false,
          ),
        ),

        SizedBox(height: MediaQuery.of(context).size.height * 0.03),

        // Password
        SizedBox(
          width: fieldWidth,
          child: CustomInputField(
            label: "Password",
            hint: "Password",
            icon: Icons.lock,
            controller: password,
            obscure: true,
          ),
        ),

        SizedBox(height: MediaQuery.of(context).size.height * 0.03),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "Forgot password",
              style: TextStyle(
                color: AppConstants.textColor(context),
                fontWeight: FontWeight.w500,
              ),
            ),
            InkWell(
              onTap: () => Navigator.pushNamed(context, '/Register'),
              child: Text(
                "Create account",
                style: TextStyle(
                  color: AppConstants.textColor(context),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: MediaQuery.of(context).size.height * 0.03),

        SizedBox(
          width: fieldWidth,
          height: MediaQuery.of(context).size.height * 0.05,
          child: LoginButton(
            text: "Login",
            onPressed: () async {
              await Auth().loginUser(
                context,
                userName.text,
                password.text,
              );
            },
          ),
        ),
      ],
    );
  }
}
