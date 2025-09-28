
import 'package:flutter/material.dart';

class CustomGestureButton extends StatefulWidget {
  const CustomGestureButton({super.key});

  @override
  State<CustomGestureButton> createState() => _CustomGestureButtonState();
}

class _CustomGestureButtonState extends State<CustomGestureButton> {


  int selectedMethod = 0; // 0: Standard, 1: Express



  @override
  Widget build(BuildContext context) {
    return

      // زر Standard
      GestureDetector(
        onTap: () {
          setState(() {
            selectedMethod = 0;
          });
        },
        child: Container(
          width: 300,
          //height:55,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: selectedMethod == 0 ? const Color(0xFFEAF0FF) : const Color(0xFFF8F6F7),
            borderRadius: BorderRadius.circular(16),
            // border: Border.all(
            //   color: selectedMethod == 0 ? const Color(0xFF2256F2) : Colors.transparent,
            //   width: 2,
            // ),
          ),
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              //if (selectedMethod == 0)
              Padding(
                padding: EdgeInsets.only(left: 8.0),
                child:
                selectedMethod==1 ?Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10)
                  ),

                ):

                Icon(Icons.check_circle, color: Color(0xFF2256F2), size: 24),
              ),

              const SizedBox(width: 10,),


              Text(
                'Standard',
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),



              const SizedBox(width: 10,),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(8),
                ),

                child: const Text(
                  '5-7 days',
                  style: TextStyle(
                    color: Color(0xFF2256F2),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 170,),

              Text(
                'FREE',
                style: TextStyle(

                  color:Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),




            ],
          ),
        ),
      )
      ;
  }
}
