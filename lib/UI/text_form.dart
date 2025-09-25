import 'package:flutter/material.dart';
import 'package:login_page_ui/utils/colors.dart';

Widget Apptextform({
  required TextEditingController controller,
  String? hinttext,
  Widget? suffixIcon,
  required TextInputType keyboardType,
  TextAlign? textAlign,
  TextStyle? style,
  int? maxlength,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    style: style,
    maxLength: maxlength,
    decoration: InputDecoration(
      hintText: hinttext,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Appcolors.secondarycolor),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Appcolors.secondarycolor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Appcolors.secondarycolor),
      ),
    ),
  );
}
