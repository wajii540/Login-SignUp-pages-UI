import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login_page_ui/UI/app_text.dart';
import 'package:login_page_ui/UI/text_form.dart';
import 'package:login_page_ui/utils/colors.dart';
import 'package:login_page_ui/utils/fonts.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FirebaseAuth auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            SizedBox(height: 45),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                appText(
                  text: "Login",
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  fontfamily: null,
                ),
              ],
            ),
            SizedBox(height: 150),
            Container(
              height: 600,
              width: 300,
              color: Colors.transparent,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 115),
                    child: appText(
                      text: "Enter your email number",
                      fontSize: 15,
                      fontfamily: Appfonts.primaryfont,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 6),
                  Apptextform(
                    controller: emailController,
                    hinttext: "Enter your Phone Number",
                    keyboardType: TextInputType.emailAddress,
                    suffixIcon: Icon(
                      Icons.check_box_sharp,
                      color: Appcolors.c000000,
                      size: 20,
                    ),
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(right: 100),
                    child: appText(
                      text: "Enter your password number",
                      fontSize: 15,
                      fontfamily: Appfonts.primaryfont,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 6),
                  Apptextform(
                    controller: passwordController,
                    hinttext: "Enter your password Number",
                    keyboardType: TextInputType.text,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => context.go("/ForgetPage"),
                        child: appText(
                          text: "Forget password?",
                          fontSize: 15,
                          color: Appcolors.secondarycolor,
                          fontfamily: Appfonts.primaryfont,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  // SizedBox(height: 5),
                  SizedBox(
                    width: double.infinity, // full width
                    height: 50, // button height
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black, // black button
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            20,
                          ), // rounded corners
                        ),
                      ),
                      onPressed: () async {
                        final email = emailController.text.trim();
                        final password = passwordController.text.trim();
                        if (email.isEmpty || password.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: appText(
                                text: "please filled required fields",
                              ),
                            ),
                          );
                          return;
                        }
                        try {
                          await auth.signInWithEmailAndPassword(
                            email: email,
                            password: password,
                          );
                          context.go("/homePge");
                        } on FirebaseAuthException catch (e) {
                          print("frebase error code : ${e.code}${e.message}");
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: appText(
                                text: e.message ?? "login failed",
                              ),
                            ),
                          );
                        }
                      },
                      child: appText(
                        text: "Login",
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontfamily: Appfonts.primaryfont,
                        color: Appcolors.whitecolor,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      appText(
                        text: "Don't have an account?",
                        fontSize: 15,
                        fontfamily: Appfonts.primaryfont,
                        fontWeight: FontWeight.w500,
                      ),
                      TextButton(
                        onPressed: () => context.go("/registor"),
                        child: appText(
                          text: "Sign Up",
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          fontfamily: Appfonts.primaryfont,
                        ),
                      ),
                    ],
                  ),
                  appText(
                    text: "or",
                    fontSize: 15,
                    fontfamily: Appfonts.primaryfont,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.primarycolor,
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: Colors.grey.shade400),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      icon: Image.asset(
                        'assets/image/download.png', // your Google logo asset
                        height: 24,
                        width: 24,
                      ),
                      label: Text(
                        "Continue with Google",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                          fontFamily: Appfonts.primaryfont,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: Colors.grey.shade400),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      icon: Image.asset(
                        'assets/image/download1.png', // your Google logo asset
                        // height: 24,
                        // width: 24,
                      ),
                      label: Text(
                        "Continue with Apple",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                          fontFamily: Appfonts.primaryfont,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(height: 15),
                  appText(
                    text: "or",
                    fontSize: 15,
                    fontfamily: Appfonts.primaryfont,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.primarycolor,
                  ),
                  SizedBox(height: 10),
                  TextButton(
                    onPressed: () {},
                    child: appText(
                      text: "Continue as a Guest",
                      fontSize: 15,
                      fontfamily: Appfonts.primaryfont,
                      fontWeight: FontWeight.bold,
                      color: Appcolors.primarycolor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
