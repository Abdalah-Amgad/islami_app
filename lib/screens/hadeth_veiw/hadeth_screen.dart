import 'package:flutter/material.dart';
import 'package:islami_app/constas/images.dart';
import 'package:islami_app/screens/hadeth_veiw/hadeth_card.dart';

class HadethScreen extends StatelessWidget {
   HadethScreen({super.key});
 final PageController controller = PageController(
    viewportFraction: 0.8);
  @override
  Widget build(BuildContext context) {
    return Container(
       width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image:  DecorationImage(image:  AssetImage(ImagesAssets.hadethBackground) ,fit: BoxFit.fill ),
      ),
      child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Image.asset(ImagesAssets.quranBackground , width: 300,),
        ),
        SizedBox(
          width: 400,
          height: 550,
          child: PageView.builder(
            controller: controller,
            itemBuilder: (context , index){ return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: HadethCard(),
            );}))
          
        
      ],
      ),
    );
    
  }
}
