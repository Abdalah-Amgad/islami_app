
import 'package:flutter/material.dart';
import 'package:islami_app/constas/colores.dart';
import 'package:islami_app/constas/images.dart';
import 'package:islami_app/screens/hadeth_veiw/hadeth_screen.dart';
import 'package:islami_app/screens/home_screen/widgets/BottomNavigationBar.dart';
import 'package:islami_app/screens/quran_veiw/quran_screen.dart';
import 'package:islami_app/screens/radio_veiw/radio_screen.dart';
import 'package:islami_app/screens/sebha_veiw/sebha_screen.dart';
import 'package:islami_app/screens/timer_veiw/timer_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex =0;
  List<Widget> screens =[
    QuranScreen(),
    HadethScreen(),
    SebhaScreen(),
    RadioScreen(),
    TimerScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index){
          setState(() {
            currentIndex =index ;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: MyColors.priamryColor,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.white,
        showUnselectedLabels: false,
        items: [
          bottomNavigationBarItem( label: 'Quran' , theicon: ImagesAssets.quranIcon),
          bottomNavigationBarItem( label: 'Hadeth' , theicon: ImagesAssets.hadethIcon),
          bottomNavigationBarItem( label: 'Sebha' , theicon: ImagesAssets.sebhaIcon),
          bottomNavigationBarItem( label: 'Radio' , theicon: ImagesAssets.radioIcon),
          bottomNavigationBarItem( label: 'Timer' , theicon: ImagesAssets.timerIcon),
      ]),
      body: screens[currentIndex] ,
    );
  }
}