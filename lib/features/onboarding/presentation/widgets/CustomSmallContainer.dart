

import 'package:flutter/material.dart';
class CustomSmallContainer extends StatelessWidget {
  final String text;
  final Color? textcolor;
  final Color? backgroundColor;
  final double? height;
  final double? width;




  const CustomSmallContainer({super.key,
    required this.text,
    this.textcolor,
    this.backgroundColor,
    this.height,
    this.width,




  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child:  Center(
        child: Text(
          text,//قادمه من ال api فيما بعد
          style: TextStyle(
            color: textcolor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
