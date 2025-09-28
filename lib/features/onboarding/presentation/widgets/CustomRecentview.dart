import 'package:flutter/material.dart';

class Customrecentview extends StatelessWidget {
  const Customrecentview({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [


        const Text(
          'Recently viewed',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 56,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 6,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) => CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage(
                'https://randomuser.me/api/portraits/women/${40 + index}.jpg',
              ),
            ),
          ),
        ),



      ],
    );
  }
}
