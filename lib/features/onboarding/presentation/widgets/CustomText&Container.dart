import 'package:flutter/material.dart';

class CustomTextContainer extends StatelessWidget {

  final String ? title;
  final String ? topic;




  const CustomTextContainer({
    super.key,
    this.title,
    this.topic,



  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration:BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(10)



      ),
      child: Column(children: [


        // Shopping Address

        Row(
          children: [
            const Icon(Icons.campaign_rounded, color: Color(0xFF2256F2), size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title!,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.black45),
          ],
        ),

        const SizedBox(height: 4),
         Text(topic!,
          style: TextStyle(
            color: Colors.black54,
            fontSize: 15,
          ),
        ),







      ],),
    )
    ;
  }
}
