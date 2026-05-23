import 'package:appdid_task/Screens/Home_Screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  login() async{
    if(usernameController.text == "admin" && passwordController.text == "1234"){
      SharedPreferencesAsync prefs = await SharedPreferencesAsync();

      await prefs.setBool("login", true);

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) =>
        const HomeScreen(),

      ));
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid Credentials"))
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
      ),

      body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller:  usernameController,
                decoration: const InputDecoration(
                  hintText: "UserName"
                ),
              ),
              const SizedBox(height: 20,),
              TextField(
                controller:  passwordController,
                decoration: const InputDecoration(
                    hintText: "Password"
                ),
              ),
              const SizedBox(height: 30,),
              ElevatedButton(
                  onPressed: login,
                  child: const Text("Login"),
              ),
            ],
          ),

      ),
    );
  }
}
