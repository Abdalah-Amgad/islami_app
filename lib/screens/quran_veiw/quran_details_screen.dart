import 'package:flutter/material.dart';
import 'package:islami_app/constas/colores.dart';
import 'package:islami_app/constas/images.dart';
import 'package:islami_app/models/quran/quran_model.dart';


class QuranDetailsScreen extends StatelessWidget {
  
   QuranDetailsScreen({super.key ,});

  @override
  Widget build(BuildContext context) {
     final QuranModel args = ModalRoute.of(context)!.settings.arguments as QuranModel;
    return Scaffold(
    backgroundColor:MyColors.background ,
      appBar: AppBar( backgroundColor: MyColors.background,
      automaticallyImplyLeading: false,
       leading:  IconButton(onPressed: (){ Navigator.pop(context);}, icon: Icon(Icons.arrow_back , color: MyColors.priamryColor,)),
       title: Text(args.suraNameEN, style: TextStyle(color: MyColors.priamryColor,fontSize:20, fontWeight: FontWeight.w700 ),),
       centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
          Image.asset(ImagesAssets.quranLeftCorner),
          Text(args.suraNameAR, style: TextStyle(color: MyColors.priamryColor,fontSize:24, fontWeight: FontWeight.w700 ),),
          Image.asset(ImagesAssets.quranRightCorner),
        ],),
         Expanded(
           child: ListView.builder(
             itemCount: 1,
            itemBuilder: (context, index){
            return  Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: Text('fasfasfasfasfasdfasdf',style:TextStyle( color: MyColors.priamryColor ,fontSize: 20, fontWeight: FontWeight.w700),),
            );
           }),
         ),
         Image.asset(ImagesAssets.quranBottom),
         
      ],)
      
    );
  }
}