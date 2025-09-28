import 'package:flutter/material.dart';
import 'package:tasks/features/onboarding/domain/Entity/product_entity.dart';

import '../widgets/CustomNextButton.dart';
import '../widgets/CustomSmallContainer.dart';
import '../widgets/CustomgestureButton.dart';

class ProductDetailsPage extends StatelessWidget {


  final  ProductEntity detailsprod;


  const ProductDetailsPage({super.key,
  required this.detailsprod
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      body:ListView(
        //crossAxisAlignment: CrossAxisAlignment.start,




        children: [

        Image.network(detailsprod.image,
          height: 439,
          width:double.infinity,fit:BoxFit.cover,),


         Container(
           margin: EdgeInsets.all(14),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,

             children: [




             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [

                    Text("${detailsprod.price}"
                     ,

                     style: TextStyle(
                       fontSize: 26,
                       fontWeight: FontWeight.bold,
                     ),
                   ),


                 //Customnextbutton(ontap: (){},icon: Icons.assistant_direction_sharp)
                 
                 InkWell(
                     onTap: (){},
                     child: Image.asset("images/Share.png"))


               ],
             ),

             const SizedBox(height: 13,),

             Text(detailsprod.description
               ,
               style: TextStyle(
                 fontSize: 15,
                 //fontWeight: FontWeight.bold,
               ),
             ),

             const SizedBox(height: 10,),

             Row(children: [

               Text("Variations"
                 ,

                 style: TextStyle(
                   fontSize: 20,
                   fontWeight: FontWeight.bold,
                 ),
               ),

               const SizedBox(width: 13,),

               CustomSmallContainer(text: "Pink",),
               const SizedBox(width: 8,),

               CustomSmallContainer(text: "M",),

               Spacer(),
               Customnextbutton(ontap: (){}, icon: Icons.arrow_forward_outlined)





             ],)

             // CustomGestureButton(),
             // const SizedBox(height: 10,),
             //
             // CustomGestureButton()





           ],),



         )











      ],),




    );
  }
}
