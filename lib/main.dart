import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:login_page_ui/navigation/routing.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized;
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyCC3QLhMWiWI9mmXTed3NpFjszwYno3sAk",
      appId: "1:648742947637:android:4f41a5e864656becc15a7c",
      messagingSenderId: "648742947637",
      projectId: "login-sign-up-pages-7a819",
    ),
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
