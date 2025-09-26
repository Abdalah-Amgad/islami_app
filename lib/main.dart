import 'package:flutter/material.dart';
import 'package:islami_app/constas/routes_names.dart';
import 'package:islami_app/screens/home_screen/home.dart';
import 'package:islami_app/screens/quran_veiw/quran_details_screen.dart';
import 'package:islami_app/screens/splash_screens/first_splash_screen/first_splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: RoutesNames.firstSplashScreen,
      routes: {
      RoutesNames.firstSplashScreen: (context) => FirstSplash(),
      RoutesNames.homeScreen:(context)=> HomeScreen(),
      RoutesNames.quranDetails: (context)=> QuranDetailsScreen() 
      },
    );  
  }
}
