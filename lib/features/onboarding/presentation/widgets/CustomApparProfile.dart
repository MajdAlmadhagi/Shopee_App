import 'package:flutter/material.dart';

class CustomApparProfile extends StatelessWidget {
  final String title1;
  final String title2;


  const CustomApparProfile({super.key,
  required this.title1,
    required this.title2,


  });

  @override
  Widget build(BuildContext context) {
    return    Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage('https://randomuser.me/api/portraits/women/44.jpg'),
        ),
        const SizedBox(width: 12),
        Column(children: [

          Text(
            title1,
            style: const TextStyle( fontSize: 21,fontWeight:FontWeight.bold),
          ),

          Text(
            title2,
            style: const TextStyle( fontSize: 16,),
          )


        ],),
        const Spacer(),

        Container(
          height: 40,
          width: 40,

          decoration: BoxDecoration(
              color:Colors.grey[100],
              borderRadius: BorderRadius.circular(30)

          ),



          child: IconButton(
            icon: const Icon(Icons.filter_center_focus_rounded, color: Color(0xFF2256F2)),
            onPressed: () {},
          ),
        ),

        VerticalDivider(width:5,),

        Container(
          height: 40,
          width: 40,

          decoration: BoxDecoration(
              color:Colors.grey[100],
              borderRadius: BorderRadius.circular(30)

          ),
          child: IconButton(
            icon: const Icon(Icons.filter_list_sharp, color: Color(0xFF2256F2)),
            onPressed: () {},
          ),
        ),


        VerticalDivider(width:5,),

        Container(
          height: 40,
          width: 40,

          decoration: BoxDecoration(
              color:Colors.grey[100],
              borderRadius: BorderRadius.circular(30)

          ),
          child: IconButton(
            icon: const Icon(Icons.settings_outlined, color: Color(0xFF2256F2)),
            onPressed: () {},
          ),
        ),

      ],
    );
  }
}
