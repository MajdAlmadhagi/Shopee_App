import 'package:flutter/material.dart';

import '../widgets/CustomApparProfile.dart';
import '../widgets/CustomElevatedButton.dart';
import '../widgets/CustomSmallContainer.dart';

class ToReceivePage extends StatelessWidget {
  const ToReceivePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(


          child:  ListView(//اذا البيانات حقيقية نرجعها ل ListView.builder
            padding: const EdgeInsets.all(20),
            children: [


              // الشريط العلوي
              CustomApparProfile(title1: "To Recieve",title2: "My Oreders",),



              const SizedBox(height: 24),
              // قائمة تتبع الطلب
               Container(   //نعمل شرط يشوف اذا في عناصر او لا ونخلي شنطة الفاضي
                height: 140,


                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        'https://images.pexels.com/photos/1139744/pexels-photo-1139744.jpeg?auto=compress&w=200',

                        width: 100,
                        height: 135,
                        fit: BoxFit.cover,


                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Order #92287157',
                                style: const TextStyle( fontSize: 16,fontWeight:FontWeight.bold),
                              ),

                              Spacer(),

                              CustomSmallContainer(text: "3 items",textcolor:Colors.black87,backgroundColor: Colors.grey[350],)

                            ],
                          ),
                          Text(
                            'Standard Delivery',
                            style: const TextStyle( fontSize: 16),
                          ),




                          const SizedBox(height: 17),

                          Row(
                            children: [



                              Text(
                                'Packed',
                                style: const TextStyle(fontSize: 20, color: Colors.black87, fontWeight: FontWeight.bold),
                              ),


                              Spacer(),

                              CustomElevatedButtonWidget(
                                width: 95,
                                height: 38,
                                backgroundColor: Color(0xFF2256F2),
                                Textcolor: Colors.white,

                                text:"Track",ontap: (){

                                  Navigator.of(context).pushNamed("ToReceiveProgressPage");

                              },


                              )

                            ],
                          )


                        ],
                      ),
                    ),

                  ],
                ),
              ),


            ],
          ),

      ),
      //bottomNavigationBar: _bottomNavBar(),
    );
  }

  Widget _bottomNavBar() => BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
    ],
    currentIndex: 3,
    onTap: (_) {},
  );
}



