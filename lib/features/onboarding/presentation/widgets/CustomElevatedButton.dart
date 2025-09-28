import 'package:flutter/material.dart';

class CustomElevatedButtonWidget extends StatelessWidget {

  final void Function() ontap;


  final String text;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? Textcolor;





  const CustomElevatedButtonWidget({

    super.key,
    required this.text,
    required this.ontap,

    this.width,
    this.height,
   this.backgroundColor,
    this.Textcolor,


  });

  @override
  Widget build(BuildContext context) {
    return

      SizedBox(
        width: width,
        height: height,
        child: ElevatedButton(
          onPressed:ontap,
          style: ElevatedButton.styleFrom(
            //fixedSize:Size(40, 30),
              //Color(0xFF2256F2)
            backgroundColor: backgroundColor,
            padding: const EdgeInsets.symmetric(vertical: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side:BorderSide(color: Color(0xFF2256F2))



            ),
          ),
          child:  Text(text
            ,
            style: TextStyle(fontSize: 16,color:Textcolor ),
          ),
        ),
      );



  }
}
