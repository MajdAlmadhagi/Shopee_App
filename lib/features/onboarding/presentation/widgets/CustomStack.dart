import 'package:flutter/material.dart';

class CustomStackWidget extends StatelessWidget {
  final String text;

  const CustomStackWidget({
    super.key,
     required this.text,

  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          right: 10,
          bottom: 10,
          child:
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(8),
            ),
            child:  Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),




        ),
      ],
    );
  }
}
