
import 'package:flutter/material.dart';

class MessageDisplayWidget extends StatelessWidget {
  final String Message;


  const MessageDisplayWidget({super.key,
  required this.Message
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(

        color: Colors.blueGrey,
        child: Center(child: Text(Message,style: TextStyle(fontSize: 26),)),


      ),
    );
  }
}
