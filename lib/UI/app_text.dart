import 'package:flutter/material.dart';
import 'package:login_page_ui/utils/colors.dart';

Widget appText({
  required String text,
  double? fontSize,
  FontWeight? fontWeight,
  Color? color,
  dynamic colorsPalatte,
  fontfamily,
  TextAlign? textAlign,
}) {
  return Text(
    text,
    textAlign: textAlign,
    style: TextStyle(
      fontSize: fontSize ?? 20,
      fontWeight: fontWeight,
      color: color ?? Appcolors.secondarycolor,
      fontFamily: fontfamily,
    ),
  );
}
