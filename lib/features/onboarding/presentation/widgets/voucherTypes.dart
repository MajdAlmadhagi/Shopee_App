import 'package:flutter/material.dart';

import 'CustomElevatedButton.dart';

class Vouchertypes extends StatelessWidget {
  final String validDate;
  final String description;
  final IconData icon;




  const Vouchertypes({
    super.key,
   required this.validDate,
  required this.description,
    required this.icon

  }



      );

  @override
  Widget build(BuildContext context) {
    return Stack(children: [

      //الطبقه السفليه
      Image.asset("images/Subtraction.png" ,),



      // الطبقة العلوية 1: نص
      Positioned(
        top: 6,

        left: 20,
        child: Row(
          //mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Voucher',
              style: TextStyle(
                color: Color(0xFF2256F2),
                fontSize: 18,
                fontWeight: FontWeight.bold,
                //backgroundColor: Colors.black54, // خلفية للنص لتحسين الرؤية
              ),
            ),


            const SizedBox(width: 110,),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.pink[50],

                borderRadius: BorderRadius.circular(8),
              ),

              child:  Text(
                'Valid Until $validDate',
                style: TextStyle(
                  color:Colors.black87 ,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),



          ],
        ),
      ),

      Positioned(
          top: 35,

          right: 10,
          child: Image.asset("images/Line.png")
      ),



      Positioned(


          top: 55,

          left: 20,




          child:Row(children: [

            Icon(icon,color: Color(0xFF2256F2),),

            const SizedBox(width: 5,),


            Text(description,style: TextStyle(
              color: Color(0xFF2256F2),
              fontSize: 18,
              fontWeight: FontWeight.bold,
              //backgroundColor: Colors.black54, // خلفية للنص لتحسين الرؤية
            ),)



          ],) ),

      Positioned(

          top: 80,

          left: 20,


          child:Row(
            children: [
              Text("5% off your next order",style: TextStyle(
                color: Colors.black87,
                fontSize: 12,
                //fontWeight: FontWeight.bold,
                //backgroundColor: Colors.black54, // خلفية للنص لتحسين الرؤية
              ),),





            ],
          ) ),


      Positioned(

          bottom: 10,
          right: 10,


          child: CustomElevatedButtonWidget(

            ontap: (){},

            text:"Apply",
            width: 90,
            height: 30,
            backgroundColor:Color(0xFF2256F2),
            Textcolor: Colors.white,

          )
      )





    ],);
  }
}
