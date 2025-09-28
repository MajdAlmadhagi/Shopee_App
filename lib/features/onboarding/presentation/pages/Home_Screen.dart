
import 'package:flutter/material.dart';
import 'package:tasks/features/onboarding/presentation/pages/setting_screen.dart';
import 'package:tasks/features/onboarding/presentation/pages/to_recieve_screen.dart';
import 'package:tasks/features/onboarding/presentation/pages/wishlist_screen.dart';

import '../widgets/CustomNavigationBar.dart';
import 'cart_screen.dart';
import 'flash screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int selectedIndex=0;

  List<Widget> widgets=[

    FlashSalePage(),
    WishlistPage(),
    ToReceivePage(),
    CartPage(),
    SettingsFullPage()



  ];





  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body:widgets.elementAt(selectedIndex) ,

      bottomNavigationBar: BottomNavigationBar(

        type: BottomNavigationBarType.fixed,
        selectedItemColor:  Colors.black87,
        unselectedItemColor: Color(0xFF2256F2),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined,size:30,),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_rounded,size:30,),
            label: '',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.my_library_books_outlined,size:30,),
            label: '',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined,size:30 ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.perm_identity,size:30),
            label: '',
          ),
        ],
        currentIndex: selectedIndex,
        onTap: (i) {

          setState(() {
            selectedIndex=i;
          });
        },
      ),








    );
  }
}
