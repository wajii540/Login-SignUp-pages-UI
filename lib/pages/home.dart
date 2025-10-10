import 'package:flutter/material.dart';
import 'package:login_page_ui/UI/app_text.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Column(children: [appText(text: "Home")])),
    );
  }
}
