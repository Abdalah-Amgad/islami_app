import 'package:flutter/material.dart';


BottomNavigationBarItem bottomNavigationBarItem ( {required String label , required String theicon}){
  return        BottomNavigationBarItem(
          activeIcon: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(20)
        ),
            child: Image.asset(  theicon , height: 25, width: 25)),
          icon: Image.asset(theicon,height: 25, width: 25), label: label);
}