import 'package:dncc2/authentication/signUp.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:with_space_between/with_space_between.dart';

import '../navigation/navigation.dart';
import '../reuse_widget/reuse_widget.dart';
import '../ui/colors.dart';
import '../ui/typography.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 🔹 Background image di atas
          SizedBox(
            height: 250, // batasi tinggi biar tidak nutup semua layar
            width: double.infinity,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image.asset('assets/images/square.png', fit: BoxFit.cover),
            ),
          ),

          // 🔹 Isi konten di-scroll
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(30, 100, 30, 30),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                      height: 100,
                      width: 100,
                    ),
                    Text(
                      "Welcome Back",
                      style: mSemiBold.copyWith(color: textDark),
                    ),
                    Text(
                      "Login to continue your journey on FoodPedia!!",
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: xsMedium.copyWith(color: buttonInActive),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Username",
                          style: xsMedium.copyWith(color: textDark),
                        ),
                        myTextField(
                          labelText: "Masukkan username anda",
                          controller: TextEditingController(),
                        ),
                      ].withSpaceBetween(height: 5),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Password",
                          style: xsMedium.copyWith(color: textDark),
                        ),
                        myTextFieldPassword(
                          isObscured: true,
                          labelText: "Masukkan password anda",
                          controller: TextEditingController(),
                        ),
                      ].withSpaceBetween(height: 5),
                    ),
                    CustomButton(
                      isActive: true,
                      title: "Login",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NavigationScreen(),
                          ),
                        );
                      },
                    ),
                    Center(
                      child: RichText(
                        textAlign: TextAlign.left,
                        text: TextSpan(
                          text: "Dont have an account? ",
                          style: xsMedium.copyWith(color: textDark),
                          children: [
                            TextSpan(
                              text: "SignUp",
                              style: xsBold.copyWith(color: textBrown),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Signup(),
                                    ),
                                  );
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ].withSpaceBetween(height: 20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
