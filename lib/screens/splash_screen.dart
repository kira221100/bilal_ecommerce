import 'package:flutter/material.dart';
import 'dart:async';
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
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/logo_icon.png',
                    width: MediaQuery.sizeOf(context).width*0.5,
                    height: MediaQuery.sizeOf(context).height*0.1,
                  ),
                  Image.asset(
                    'assets/Logo.png',
                    width: MediaQuery.sizeOf(context).width*0.5,
                    height: MediaQuery.sizeOf(context).height*0.1,
                  ),
                  // const SizedBox(height: 20),
                  // const Text(
                  //   'OnlineShop',
                  //   style: TextStyle(
                  //     fontSize: 32,
                  //     fontWeight: FontWeight.bold,
                  //     color: Colors.black,
                  //   ),
                  // ),
                  // const SizedBox(height: 8),
                  // const Text(
                  //   'ECOMMERCE APPLICATION',
                  //   style: TextStyle(
                  //     fontSize: 14,
                  //     fontWeight: FontWeight.w500,
                  //     color: Colors.red,
                  //     letterSpacing: 1,
                  //   ),
                  // ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Image.asset(
                  'assets/Powered by Technupur.png',
                  width: MediaQuery.sizeOf(context).width * 0.6,
                  height: MediaQuery.sizeOf(context).height * 0.05,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 