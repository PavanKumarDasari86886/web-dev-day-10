import 'dart:async';

import 'package:flutter/material.dart';

import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff4F46E5), Color(0xff6D28D9)],

            begin: Alignment.topLeft,

            end: Alignment.bottomRight,
          ),
        ),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              const Icon(
                Icons.menu_book_rounded,

                size: 120,

                color: Colors.white,
              ),

              const SizedBox(height: 25),

              const Text(
                "BookVerse",

                style: TextStyle(
                  fontSize: 38,

                  fontWeight: FontWeight.bold,

                  color: Colors.white,

                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Read • Discover • Explore",

                style: TextStyle(fontSize: 18, color: Colors.white70),
              ),

              const SizedBox(height: 50),

              const CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
