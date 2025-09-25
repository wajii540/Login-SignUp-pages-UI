import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login_page_ui/UI/app_text.dart';
import 'package:login_page_ui/UI/text_form.dart';
import 'package:login_page_ui/utils/colors.dart';
import 'package:login_page_ui/utils/fonts.dart';

class ForgetPage extends StatelessWidget {
  ForgetPage({super.key});
  final TextEditingController phonenoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Appcolors.secondarycolor),
          onPressed: () => context.go("/"),
        ),
        title: appText(
          text: "Forgot",
          fontSize: 30,
          fontWeight: FontWeight.w700,
          fontfamily: Appfonts.primaryfont,
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.only(top: 40),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Center(
                child: Column(
                  children: [
                    Image(image: AssetImage("assets/image/cuate.png")),
                  ],
                ),
              ),
              SizedBox(height: 50),
              appText(
                text: "Forgot Password? ",
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontfamily: Appfonts.primaryfont,
              ),
              SizedBox(height: 5),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: appText(
                  text:
                      " Don't worry! It happens. Please enter phone number assocaited with your account",
                  textAlign: TextAlign.center,
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  fontfamily: Appfonts.primaryfont,
                  color: Appcolors.textcolor,
                ),
              ),
              SizedBox(height: 30),
              Container(
                height: 150,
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
                      controller: phonenoController,
                      hinttext: "Enter your Phone Number",
                      keyboardType: TextInputType.number,
                      suffixIcon: Icon(
                        Icons.check_box_sharp,
                        color: Appcolors.c000000,
                        size: 20,
                      ),
                    ),
                    SizedBox(height: 10),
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
                        onPressed: () => context.go("/VerifyPage"),
                        child: appText(
                          text: "Get OTP",
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontfamily: Appfonts.primaryfont,
                          color: Appcolors.whitecolor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
