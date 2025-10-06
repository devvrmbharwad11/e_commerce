import 'package:e_shopp/e_commerce/Screeen/login_screen.dart';
import 'package:e_shopp/e_commerce/Screeen/navscreen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final accessToken = prefs.getString('access_token');

  runApp(MyApp(accessToken: accessToken));
}

class MyApp extends StatelessWidget {
  final String? accessToken;
  const MyApp({super.key, this.accessToken});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'e shopp',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: accessToken != null ? Navscreen() : const LoginScreen(),
    );
  }
}