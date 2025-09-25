import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login_page_ui/UI/app_text.dart';
import 'package:login_page_ui/UI/buildOTP.dart';
import 'package:login_page_ui/utils/colors.dart';
import 'package:login_page_ui/utils/fonts.dart';

class VerifyPage extends StatelessWidget {
  VerifyPage({super.key});
  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Appcolors.secondarycolor),
          onPressed: () => context.go("/ForgetPage"),
        ),
        title: appText(
          text: "Verify",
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
                    Image(image: AssetImage("assets/image/verify image.png")),
                  ],
                ),
              ),
              SizedBox(height: 50),
              appText(
                text: "Enter OTP ",
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontfamily: Appfonts.primaryfont,
              ),
              SizedBox(height: 5),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: appText(
                  text: " An 4 digit OTP has been sent",
                  textAlign: TextAlign.center,
                  fontSize: 15,
                  fontWeight: FontWeight.w300,
                  fontfamily: Appfonts.primaryfont,
                  color: Appcolors.textcolor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: appText(
                  text: " 458-456-6789",
                  textAlign: TextAlign.center,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  fontfamily: Appfonts.primaryfont,
                  color: Appcolors.secondarycolor,
                ),
              ),
              SizedBox(height: 15),
              Container(
                height: 200,
                width: 300,
                color: Colors.transparent,
                child: Column(
                  children: [
                    SizedBox(height: 6),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(4, (index) => buildotpbox()),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),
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
                        onPressed: () {},
                        child: appText(
                          text: "Verify",
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontfamily: Appfonts.primaryfont,
                          color: Appcolors.whitecolor,
                        ),
                      ),
                    ),
                    SizedBox(height: 7),
                    TextButton(
                      onPressed: () {},
                      child: appText(
                        text: "Resend OTP",
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        fontfamily: Appfonts.primaryfont,
                        color: Appcolors.primarycolor,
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
