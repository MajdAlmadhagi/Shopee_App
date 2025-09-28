import 'package:flutter/material.dart';

import '../widgets/CustomListTile.dart';

class SettingsFullPage extends StatelessWidget {
  const SettingsFullPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold,fontSize:25)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,

      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        children: [
          _sectionTitle('Personal'),
          CustomListTile(title: "Profile",onTap: (){Navigator.of(context).pushNamed("SettingsProfilePage");},),
          CustomListTile(title: "Shipping Address",),
          CustomListTile(title: "Payment Methods",onTap: (){Navigator.of(context).pushNamed("SettingsAddCardPage");},),
          const SizedBox(height: 16),
          _sectionTitle('Shop'),
          CustomListTile(title: "Country", trailing: const Text('Vietnam', style: TextStyle(color: Colors.black,fontSize:15))),
          CustomListTile(title: "Currency", trailing: const Text('24 USD', style: TextStyle(color: Colors.black,fontSize:15))),
          CustomListTile(title: "Sizes", trailing: const Text('UK', style: TextStyle(color: Colors.black,fontSize:15))),
          CustomListTile(title: "Terms and Conditions",),
          const SizedBox(height: 16),
          _sectionTitle('Account'),
          CustomListTile(title:"Language", trailing: const Text('English', style: TextStyle(color: Colors.black,fontSize:15))),
          CustomListTile(title: "About Slada",),
          const SizedBox(height: 24),
          InkWell(
            onTap: (){



            },
            child: Text(
              'Delete My Account',
              style: TextStyle(color: Colors.red,),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            'Slada',
            style: TextStyle(color: Colors.black87, fontSize: 20,fontWeight: FontWeight.bold),
            textAlign: TextAlign.left,
          ),

          Text(
            'Version 1.0 April, 2020',
            style: TextStyle(color: Colors.black54, fontSize: 13),
            textAlign: TextAlign.left,
          ),

          const SizedBox(height: 30,)
        ],
      ),
      //bottomNavigationBar: _bottomNavBar(),
    );
  }

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 4),
    child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
  );



  Widget _bottomNavBar() => BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
    ],
    currentIndex: 4,
    onTap: (_) {},
  );
}