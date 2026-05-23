import 'package:appdid_task/Screens/Home_Screen/home_screen.dart';
import 'package:appdid_task/Screens/Login_Screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  bool isLogin = false;
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkLogin();
  }
  
  Future<void> checkLogin() async{
    SharedPreferencesAsync prefs = await SharedPreferencesAsync();

    bool value = await prefs.getBool("login") ?? false;
    
    setState(() {
      isLogin = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: isLogin ? const HomeScreen() : const LoginScreen(),
    );
  }
}

