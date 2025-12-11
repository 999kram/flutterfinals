import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD39DBC),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(height: 40),

              // Logo
              Image.asset(
                'assets/images/logo.png',
                height: 160,
              ),

              Container(height: 10),

              const Text(
                "FindHome",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Container(height: 40),

              // EMAIL INPUT
              Container(
                width: 320,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "EMAIL/PHONE NUMBER",
                    border: InputBorder.none,
                  ),
                ),
              ),

              Container(height: 20),

              // PASSWORD INPUT
              Container(
                width: 320,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "PASSWORD",
                    border: InputBorder.none,
                  ),
                ),
              ),

      
              Container(height: 10),

              const Text(
                "FORGOT PASSWORD?",
                style: TextStyle(color: Colors.white),
              ),

              Container(height: 20),

              Container(
                width: 160,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/home');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  child: const Text(
                    "LOG IN",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              Container(height: 20),

              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "DON'T HAVE AN ACCOUNT? ",
                    style: TextStyle(color: Colors.white),
                  ),
                  Text(
                    "SIGN UP",
                    style: TextStyle(
                      color: Colors.purple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

    
              Container(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
