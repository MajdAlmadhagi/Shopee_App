import 'package:flutter/material.dart';

import 'CustomNextButton.dart';

class Customcontainerwithtext extends StatelessWidget {

  final String? title;
  final String? topic;

  const Customcontainerwithtext({
    super.key,
    this.title,
    this.topic


  });

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.all(10),
      decoration:BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(10)



      ),
      child: Column(children: [


        // Shopping Address

        Row(
          children: [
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
          ],
        ),

        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child:  Text(
                topic!,
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 15,
                ),
              ),
            ),

            Customnextbutton(ontap: () { },icon:Icons.edit,)

          ],
        ),







      ],),
    );
  }
}
