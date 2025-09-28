import 'package:flutter/material.dart';
class Customnextbutton extends StatelessWidget {

   final void Function()? ontap;

  final IconData? icon;


  const Customnextbutton({
    super.key,
     required this.ontap,
     required this.icon


  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,//dynamic
      child: CircleAvatar(

        radius: 16,
        backgroundColor: Color(0xFF2256F2),
        child: Icon(

          icon,
          color: Colors.white,
          size: 18,
        ),
      ),
    );
  }
}
