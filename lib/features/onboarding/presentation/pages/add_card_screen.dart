import 'package:flutter/material.dart';

class SettingsAddCardPage extends StatelessWidget {
  const SettingsAddCardPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [


              const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold,fontSize:25)),
              const Text('Payment Methods', style: TextStyle(fontSize:16)),


              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _cardWidget()),
                  const SizedBox(width: 12),////
                  Column(
                    children: [


                      InkWell(

                        onTap: (){},
                        child: Container(
                          height: 155,
                          width: 45,
                          decoration: BoxDecoration(
                            color: Color(0xFF2256F2),
                            borderRadius: BorderRadius.circular(16)



                          ),
                          child:Icon(Icons.add,size: 28,color: Colors.white,),


                        ),
                      )


                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _bottomNavBar(),
    );
  }

  Widget _cardWidget() => Container(
    width: 280,
    height: 155,
    decoration: BoxDecoration(
      color: Colors.blue[50],
      borderRadius: BorderRadius.circular(18),
    ),
    padding: const EdgeInsets.all(10),
    child: Column(
      //crossAxisAlignment: CrossAxisAlignment.start,
      children: [


        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

          Image.asset("images/Mastercard.png"),
          const SizedBox(width: 16),

          Container(
            height: 40,
            width: 40,

            decoration: BoxDecoration(
                color:Colors.blue[100],
                borderRadius: BorderRadius.circular(30)

            ),
            child: IconButton(
              icon: const Icon(Icons.settings_outlined, color: Color(0xFF2256F2)),
              onPressed: () {},
            ),
          ),

        ],),



            //mainAxisAlignment: MainAxisAlignment.center,




        SizedBox(height: 20),

        Text('**** **** **** 1579', style: TextStyle(fontSize: 18, letterSpacing: 7)),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('AMANDA MORGAN', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('12/22', style: TextStyle(color: Colors.black54)),

                ],
              ),
              //SizedBox(height: 4),




      ],
    ),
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