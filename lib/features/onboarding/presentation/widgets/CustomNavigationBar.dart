import 'package:flutter/material.dart';

class CustomNavBarWidget extends StatelessWidget {




  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor:  Colors.black87,
      unselectedItemColor: Color(0xFF2256F2),
      showSelectedLabels: false,
      showUnselectedLabels: false,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border_rounded),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_outlined ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.perm_identity),
          label: '',
        ),
      ],
      currentIndex: 0,
      onTap: (_) {},
    );
  }
}