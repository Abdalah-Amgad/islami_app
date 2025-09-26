import 'package:flutter/material.dart';
import 'package:islami_app/constas/images.dart';
import 'package:islami_app/screens/home_screen/home.dart';

class FirstSplash extends StatefulWidget {
  const FirstSplash({super.key});

  @override
  State<FirstSplash> createState() => _FirstSplashState();
  
}

class _FirstSplashState extends State<FirstSplash> {
  @override
   void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  HomeScreen()),
      );
    });
  }
  Widget build(BuildContext context) {
    return Image.asset(ImagesAssets.firstSplashImage);
  }
}