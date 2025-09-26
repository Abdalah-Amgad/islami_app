import 'package:flutter/material.dart';
import 'package:islami_app/constas/images.dart';

class SebhaScreen extends StatelessWidget {
  const SebhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
       width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image:  DecorationImage(image:  AssetImage('assets/images/sebha Background.png') ,fit: BoxFit.fill ),
      ),
      child: Column(
        children: [
           Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Image.asset(ImagesAssets.quranBackground , width: 300,),
        ),
        ],
      ),
    );
  }
}