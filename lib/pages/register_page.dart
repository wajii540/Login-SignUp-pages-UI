import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login_page_ui/UI/app_text.dart';
import 'package:login_page_ui/UI/text_form.dart';
import 'package:login_page_ui/utils/colors.dart';
import 'package:login_page_ui/utils/fonts.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final TextEditingController phoneNoController = TextEditingController();
  final TextEditingController emailNoController = TextEditingController();
  final TextEditingController passwordNoController = TextEditingController();
  final TextEditingController againpasswordNoController =
      TextEditingController();
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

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
                  text: "Registor ",
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  fontfamily: Appfonts.primaryfont,
                ),
              ],
            ),
            SizedBox(height: 30),
            Container(
              height: 700,
              width: 300,
              color: Colors.transparent,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 115),
                    child: appText(
                      text: "Enter your mobile number",
                      fontSize: 15,
                      fontfamily: Appfonts.primaryfont,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 6),
                  Apptextform(
                    controller: phoneNoController,
                    hinttext: "Enter your Phone Number",
                    keyboardType: TextInputType.number,
                    suffixIcon: Icon(
                      Icons.check_box_sharp,
                      color: Appcolors.c000000,
                      size: 20,
                    ),
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(right: 120),
                    child: appText(
                      text: "Enter your email number",
                      fontSize: 15,
                      fontfamily: Appfonts.primaryfont,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 6),
                  Apptextform(
                    controller: emailNoController,
                    hinttext: "Enter your email Number",
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(right: 102),
                    child: appText(
                      text: "Enter your password number",
                      fontSize: 15,
                      fontfamily: Appfonts.primaryfont,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 6),
                  Apptextform(
                    controller: passwordNoController,
                    hinttext: "Enter your password Number",
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(right: 80),
                    child: appText(
                      text: "Re-Enter your password number",
                      fontSize: 15,
                      fontfamily: Appfonts.primaryfont,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 6),
                  Apptextform(
                    controller: againpasswordNoController,
                    hinttext: "Re-Enter your password Number",
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(height: 20),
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
                        final mobileNo = phoneNoController.text.trim();
                        final email = emailNoController.text.trim();
                        final password = passwordNoController.text.trim();
                        final re_enter_pass =
                            againpasswordNoController.text.trim();
                        againpasswordNoController.text.trim();
                        if (mobileNo.isEmpty ||
                            email.isEmpty ||
                            password.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: appText(
                                text: "please filledall reqiured fields",
                              ),
                            ),
                          );
                          return;
                        }
                        if (password != re_enter_pass) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: appText(text: "password do not match"),
                            ),
                          );
                          return;
                        }
                        try {
                          final cred = await auth
                              .createUserWithEmailAndPassword(
                                email: email,
                                password: password,
                              );
                          final uid = cred.user?.uid;
                          if (uid != null) {
                            await firestore.collection("user").doc(uid).set({
                              "mobile NO": mobileNo,
                              "email": email,
                              "creaditAt": FieldValue.serverTimestamp(),
                            });
                          }
                          context.go("/loginPage");
                          // You can add additional logic here, e.g., saving user info to Firestore
                        } on FirebaseAuthException catch (e) {
                          Navigator.of(context, rootNavigator: true).pop();
                          print(
                            "FirebaseAuthException during register: ${e.code}${e.message}",
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: appText(
                                text: e.message ?? "registerion failed",
                              ),
                            ),
                          );
                        }
                      },

                      child: appText(
                        text: "Sign up",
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
                        onPressed: () => context.go("/"),
                        child: appText(
                          text: "Sign in",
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
