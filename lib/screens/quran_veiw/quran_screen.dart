import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:islami_app/constas/colores.dart';
import 'package:islami_app/constas/images.dart';
import 'package:islami_app/constas/routes_names.dart';
import 'package:islami_app/models/quran/quran_Deatiels.dart';
import 'package:islami_app/models/quran/quran_model.dart';


class QuranScreen extends StatelessWidget {

  const QuranScreen({super.key });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image:  DecorationImage(image:  AssetImage(ImagesAssets.quranBackground2) ,fit: BoxFit.fill ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
       children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Image.asset(ImagesAssets.quranBackground ,),
        ),
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: TextFormField(
            style: TextStyle(color: Colors.white),
            cursorColor: MyColors.priamryColor,
            decoration: InputDecoration(
              enabledBorder:  OutlineInputBorder( borderSide:BorderSide(color: MyColors.priamryColor)),
              prefixIcon: Image.asset(ImagesAssets.suraNameIcon),
              hint: Text('Sura Name' , style: TextStyle(color: Colors.white , fontWeight: FontWeight.w700, fontSize: 16 ),),
               focusedBorder: OutlineInputBorder(
                 borderSide: BorderSide(color: MyColors.priamryColor)
               )
            ),
          ),
        )
        , Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17 , vertical: 10),
          child: Text('Most Recently' , style:  TextStyle(color: Colors.white , fontWeight: FontWeight.w700, fontSize: 16),),
        )
        ,SizedBox(
          height: 150,
          width: double.infinity,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 15),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context,index){
            return Container(
               width: 285,
               decoration: BoxDecoration(
                 color: MyColors.priamryColor,
                borderRadius: BorderRadius.circular(10)
               ),
               child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(quranDetails[0].suraNameEN,style:TextStyle(color: Colors.black,fontWeight: FontWeight.w700,fontSize: 24),),
                        Text(quranDetails[0].suraNameAR,style:TextStyle(color: Colors.black,fontWeight: FontWeight.w700,fontSize: 24),),
                        Text('${quranDetails[0].ayaNumbers} Verses',style:TextStyle(color: Colors.black,fontWeight: FontWeight.w700,fontSize: 14),)
                      ],
                    ),
                  ),
                  Expanded(
                    child: Image.asset(ImagesAssets.quranmostrecentlyicon ))
                ],
               ),
            );
          }, separatorBuilder:(context,index){ return SizedBox(width: 10, );}, itemCount: 5),
        )
         ,Padding(
           padding: const EdgeInsets.symmetric(horizontal: 20 ,vertical: 15),
           child: Text('Suras List' , style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700,fontSize: 16),),
         ),
         Expanded(
           child: ListView.separated(itemBuilder: (context,index){
                return  Bounceable(
                  onTap: () {
                    Navigator.pushNamed(context, RoutesNames.quranDetails ,arguments: quranDetails[index]);
                  },
                  child: Row(
                    //spacing: 100,
                    //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                  Image.asset(ImagesAssets.suraIcon),
                  SizedBox(width: 24,),
                  Column(
                    
                    children: [
                      Text(quranDetails[index].suraNameEN , style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700,fontSize: 16)),
                      Text('${quranDetails[index].ayaNumbers} Verses', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700,fontSize: 14)),
                    ]
                  ),
                    Spacer(),
                    Text(quranDetails[index].suraNameAR , style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700,fontSize: 16)),
                                ],
                              ),
                );
           }, separatorBuilder: (context, index){ return Divider( indent: 30, endIndent: 30, thickness: 5,);}, itemCount: quranDetails.length),
         )
       ],
       
      ) ,
    );
  }
}
