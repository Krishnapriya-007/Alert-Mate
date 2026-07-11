import 'package:flutter/material.dart';
import 'signup_screen.dart';
import '../theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  bool hidePassword = true;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8F9FD),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(25),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 20),

              Center(

                child: Container(

                  height: 110,
                  width: 110,

                  decoration: BoxDecoration(

                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(30),

                  ),

                  child: const Icon(
                    Icons.shield,
                    color: Colors.red,
                    size: 70,
                  ),

                ),

              ),

              const SizedBox(height: 35),

              const Text(

                "Welcome Back",

                style: TextStyle(

                  fontSize: 32,
                  fontWeight: FontWeight.bold,

                ),

              ),

              const SizedBox(height: 8),

              const Text(

                "Login to continue using Alert Mate",

                style: TextStyle(

                  color: Colors.grey,
                  fontSize: 16,

                ),

              ),

              const SizedBox(height: 35),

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

              const SizedBox(height: 20),

              TextField(

                controller: passwordController,

                obscureText: hidePassword,

                decoration: InputDecoration(

                  prefixIcon: const Icon(Icons.lock),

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

                  hintText: "Password",

                  filled: true,

                  fillColor: Colors.white,

                  border: OutlineInputBorder(

                    borderRadius: BorderRadius.circular(18),

                    borderSide: BorderSide.none,

                  ),

                ),

              ),

              const SizedBox(height: 12),

              Align(

                alignment: Alignment.centerRight,

                child: TextButton(

                  onPressed: () {},

                  child: const Text(

                    "Forgot Password?",

                    style: TextStyle(

                      color: Colors.red,

                    ),

                  ),

                ),

              ),

              const SizedBox(height: 15),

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

                    "LOGIN",

                    style: TextStyle(

                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,

                    ),

                  ),

                ),

              ),

              const SizedBox(height: 25),

              Row(

                children: const [

                  Expanded(child: Divider()),

                  Padding(

                    padding: EdgeInsets.symmetric(horizontal: 10),

                    child: Text("OR"),

                  ),

                  Expanded(child: Divider()),

                ],

              ),

              const SizedBox(height: 25),

              SizedBox(

                width: double.infinity,

                height: 58,

                child: OutlinedButton.icon(

                  icon: Image.network(

                    "https://upload.wikimedia.org/wikipedia/commons/thumb/5/53/Google_%22G%22_Logo.svg/512px-Google_%22G%22_Logo.svg.png",

                    height: 25,

                  ),

                  label: const Text(

                    "Continue with Google",

                    style: TextStyle(

                      fontSize: 16,
                      color: Colors.black,

                    ),

                  ),

                  onPressed: () {},

                ),

              ),

              const SizedBox(height: 35),

              Container(

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(

                  color: Colors.red.shade50,

                  borderRadius: BorderRadius.circular(18),

                ),

                child: Row(

                  children: const [

                    Icon(

                      Icons.warning_amber_rounded,

                      color: Colors.red,

                      size: 40,

                    ),

                    SizedBox(width: 15),

                    Expanded(

                      child: Text(

                        "Tap the SOS button anytime to instantly alert trusted contacts and share your live location.",

                        style: TextStyle(

                          fontSize: 14,

                        ),

                      ),

                    )

                  ],

                ),

              ),

              const SizedBox(height: 40),

              Row(

                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  const Text(

                    "Don't have an account?",

                  ),

                  TextButton(

                    onPressed: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) => const SignupScreen(),

                        ),

                      );

                    },

                    child: const Text(

                      "Sign Up",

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