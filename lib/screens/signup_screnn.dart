// lib/screens/signup_screen.dart

import 'package:flutter/material.dart';
import 'login_screen.dart';
import '../theme/app_theme.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8F9FD),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(25),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Center(

                child: Stack(

                  children: [

                    CircleAvatar(

                      radius: 55,

                      backgroundColor: Colors.red.shade100,

                      child: const Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.red,
                      ),

                    ),

                    Positioned(

                      bottom: 0,
                      right: 0,

                      child: CircleAvatar(

                        radius: 18,

                        backgroundColor: AppTheme.primaryColor,

                        child: const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 18,
                        ),

                      ),

                    )

                  ],

                ),

              ),

              const SizedBox(height: 30),

              const Text(

                "Create Account",

                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),

              ),

              const SizedBox(height: 8),

              const Text(

                "Register to start using Alert Mate",

                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),

              ),

              const SizedBox(height: 30),

              TextField(

                controller: nameController,

                decoration: InputDecoration(

                  prefixIcon: const Icon(Icons.person),

                  hintText: "Full Name",

                  filled: true,

                  fillColor: Colors.white,

                  border: OutlineInputBorder(

                    borderRadius: BorderRadius.circular(18),

                    borderSide: BorderSide.none,

                  ),

                ),

              ),

              const SizedBox(height: 18),

              TextField(

                controller: phoneController,

                keyboardType: TextInputType.phone,

                decoration: InputDecoration(

                  prefixIcon: const Icon(Icons.phone),

                  hintText: "Mobile Number",

                  filled: true,

                  fillColor: Colors.white,

                  border: OutlineInputBorder(

                    borderRadius: BorderRadius.circular(18),

                    borderSide: BorderSide.none,

                  ),

                ),

              ),

              const SizedBox(height: 18),

              TextField(

                controller: emailController,

                decoration: InputDecoration(

                  prefixIcon: const Icon(Icons.email),

                  hintText: "Email Address",

                  filled: true,

                  fillColor: Colors.white,

                  border: OutlineInputBorder(

                    borderRadius: BorderRadius.circular(18),

                    borderSide: BorderSide.none,

                  ),

                ),

              ),

              const SizedBox(height: 18),

              TextField(

                controller: passwordController,

                obscureText: hidePassword,

                decoration: InputDecoration(

                  prefixIcon: const Icon(Icons.lock),

                  hintText: "Password",

                  suffixIcon: IconButton(

                    icon: Icon(

                      hidePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),

                    onPressed: () {

                      setState(() {

                        hidePassword = !hidePassword;

                      });

                    },

                  ),

                  filled: true,

                  fillColor: Colors.white,

                  border: OutlineInputBorder(

                    borderRadius: BorderRadius.circular(18),

                    borderSide: BorderSide.none,

                  ),

                ),

              ),

              const SizedBox(height: 18),

              TextField(

                controller: confirmPasswordController,

                obscureText: hideConfirmPassword,

                decoration: InputDecoration(

                  prefixIcon: const Icon(Icons.lock_outline),

                  hintText: "Confirm Password",

                  suffixIcon: IconButton(

                    icon: Icon(

                      hideConfirmPassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),

                    onPressed: () {

                      setState(() {

                        hideConfirmPassword =
                            !hideConfirmPassword;

                      });

                    },

                  ),

                  filled: true,

                  fillColor: Colors.white,

                  border: OutlineInputBorder(

                    borderRadius: BorderRadius.circular(18),

                    borderSide: BorderSide.none,

                  ),

                ),

              ),

              const SizedBox(height: 30),

              SizedBox(

                width: double.infinity,

                height: 58,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(

                    backgroundColor: AppTheme.primaryColor,

                    shape: RoundedRectangleBorder(

                      borderRadius: BorderRadius.circular(18),

                    ),

                  ),

                  onPressed: () {},

                  child: const Text(

                    "CREATE ACCOUNT",

                    style: TextStyle(

                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,

                    ),

                  ),

                ),

              ),

              const SizedBox(height: 30),

              Container(

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(

                  color: Colors.red.shade50,

                  borderRadius: BorderRadius.circular(18),

                ),

                child: Row(

                  children: const [

                    Icon(
                      Icons.security,
                      color: Colors.red,
                      size: 40,
                    ),

                    SizedBox(width: 15),

                    Expanded(

                      child: Text(

                        "Your personal information and emergency contacts are securely protected using Firebase Authentication.",

                        style: TextStyle(
                          fontSize: 14,
                        ),

                      ),

                    )

                  ],

                ),

              ),

              const SizedBox(height: 30),

              Row(

                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  const Text(
                    "Already have an account?",
                  ),

                  TextButton(

                    onPressed: () {

                      Navigator.pushReplacement(

                        context,

                        MaterialPageRoute(

                          builder: (_) => const LoginScreen(),

                        ),

                      );

                    },

                    child: const Text(

                      "Login",

                      style: TextStyle(

                        color: Colors.red,
                        fontWeight: FontWeight.bold,

                      ),

                    ),

                  )

                ],

              )

            ],

          ),

        ),

      ),

    );

  }

}