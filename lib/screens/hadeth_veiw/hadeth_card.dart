import 'package:flutter/material.dart';
import 'package:islami_app/constas/colores.dart';
import 'package:islami_app/constas/images.dart';

class HadethCard extends StatelessWidget {
  const HadethCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Container(
        // width: 350,
        // height: 500,
        padding: EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
              color:MyColors.priamryColor,
              borderRadius: BorderRadius.circular(15),
         
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
         // crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment:  MainAxisAlignment.spaceAround,
               children: [
                 Image.asset(ImagesAssets.quranLeftCorner , color: Colors.black , width: 70,),
            Text('الحديث الاول', style: TextStyle(color: MyColors.background,fontSize:24, fontWeight: FontWeight.w700 ),),
            Image.asset(ImagesAssets.quranRightCorner ,color: Colors.black, width: 70,)
               ],
            ),
            Text('ssadasdsdsadsadsadsadasdssdasdasdasasdasdasdasdasdasdasvgsdsdfgsdgsdgsdgsdgsdfasfasfasdasdasdsadas'),
            Image.asset('assets/images/quran bottom.png' , color: Colors.black, fit: BoxFit.contain,)
          ],
        ),
        
      ),
    );
  }
}