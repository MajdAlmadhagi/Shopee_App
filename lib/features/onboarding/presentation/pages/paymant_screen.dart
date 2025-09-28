import 'package:flutter/material.dart';

import '../widgets/CustomContainerwithText.dart';
import '../widgets/CustomElevatedButton.dart';
import '../widgets/CustomNextButton.dart';
import '../widgets/voucherTypes.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({Key? key}) : super(key: key);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {

  int selectedMethod = 0; // 0: Standard, 1: Express




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _BottomNavBar(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title:const Text('Payment', style: TextStyle(color: Colors.black,fontSize:25,fontWeight:FontWeight.bold)),

          ),


    body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          //CustomTextContainer()
          Customcontainerwithtext(
            title:"Shopping Address",
            topic: "Loren ipsum dolor sit amet",


          ),

          const SizedBox(height: 4),


          Customcontainerwithtext(
            title:"Contact Information",
            topic: "+9677777777",


          ),

          const SizedBox(height: 24),

          Row(children: [

            Text('Items', style: TextStyle(color: Colors.black,fontSize:23,fontWeight:FontWeight.bold)),
            SizedBox(width: 10,),
            Container(
                width:27,
                decoration: BoxDecoration(
                    color:Colors.blueGrey[100] ,

                    borderRadius: BorderRadius.circular(30)

                ),

                //عداد المنتجات التي تم اضافتها للسلة ديناميكي
                child: Center(child: Text('2', style: TextStyle(color: Colors.black,fontSize:20,fontWeight:FontWeight.bold)))),

                Spacer(),
                CustomElevatedButtonWidget(
                  ontap: (){



                    showModalBottomSheet(
                      //backgroundColor: Colors.transparent, // لجعل خلفية الـ BottomSheet نفسه شفافة إذا أردت

                      barrierColor: Colors.white.withOpacity(0.9), // <--- هنا تتحكم بالشفافية

                      context: context,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                      ),
                      isScrollControlled: true, // إذا أردت أن يكون الـ BottomSheet قابل للتمدد
                      builder: (context) {
                        return Padding(
                          padding: const EdgeInsets.all(20),
                          child: Container(

                            width: 500, //
                            decoration: BoxDecoration(

                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                            ),



                            child: Column(
                              crossAxisAlignment:CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,//تأخذ اقل حجم او ارتفاع مبدئيا حسب العناصر الي بداخله
                              children: [
                                // هنا تضع محتوى الـ BottomSheet مثل قائمة الفواتشرز أو أي عناصر أخرى
                                Text(
                                  'Active Vouchers',

                                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                                ),

                                const SizedBox(height: 30,),


                                Vouchertypes(
                                  description:"First Purchase" ,
                                  validDate:"5.16.20",
                                  icon: Icons.shopping_bag,

                                ),


                                const SizedBox(height: 20,),


                                Vouchertypes(
                                  description:"Gift From Customer " ,
                                  validDate:"6.20.20",
                                  icon: Icons.card_giftcard_sharp,


                                ),

                                //Image.asset("images/Subtraction.png"),




                              ],
                            ),
                          ),
                        );
                      },
                    );







                  },
                  text:"Add Voucher",width:110,height:40,


                  Textcolor:Color(0xFF2256F2),


                ),











          ],),


          const SizedBox(height: 24),




          // ListView.builder(
          //
          //     itemCount:2,//ديناميكي يفترض
          //     itemBuilder: (context,i){
          //       return
          //
          //
          //
          //         Row(
          //           // crossAxisAlignment: CrossAxisAlignment.start,
          //           children: [
          //             CircleAvatar(
          //               radius: 28,
          //               backgroundImage: NetworkImage("https://images.pexels.com/photos/1139745/pexels-photo-1139745.jpeg?auto=compress&w=200"),
          //             ),
          //             const SizedBox(width: 16),
          //
          //
          //
          //             Text(
          //               "Loren ipsum dolor sit amet",
          //               style: const TextStyle(
          //                 //fontWeight: FontWeight.bod,
          //                 fontSize: 16,
          //               ),
          //             ),
          //
          //
          //             Spacer(),
          //             Text(
          //               "\$1700",
          //               style:  TextStyle(
          //                 fontWeight:FontWeight.bold,
          //                 fontSize: 16,
          //               ),
          //             ),
          //
          //
          //
          //             // Text(
          //             //   review['comment'],
          //             //   style: const TextStyle(fontSize: 15, color: Colors.black87),
          //             // ),
          //
          //
          //
          //           ],
          //         );
          //
          //
          //
          //
          //
          //
          //
          //
          //     }
          //
          //
          //
          //
          // ),




          Row(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage("https://images.pexels.com/photos/1139745/pexels-photo-1139745.jpeg?auto=compress&w=200"),
              ),
              const SizedBox(width: 16),



              Text(
                "Loren ipsum dolor sit amet",
                style: const TextStyle(
                  //fontWeight: FontWeight.bod,
                  fontSize: 16,
                ),
              ),


              Spacer(),
              Text(
                "\$1700",
                style:  TextStyle(
                  fontWeight:FontWeight.bold,
                  fontSize: 16,
                ),
              ),



              // Text(
              //   review['comment'],
              //   style: const TextStyle(fontSize: 15, color: Colors.black87),
              // ),



            ],
          ),

          const SizedBox(height: 10),

          Row(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage("https://images.pexels.com/photos/1139745/pexels-photo-1139745.jpeg?auto=compress&w=200"),
              ),
              const SizedBox(width: 16),



              Text(
                "Loren ipsum dolor sit amet",
                style: const TextStyle(
                  //fontWeight: FontWeight.bod,
                  fontSize: 16,
                ),
              ),


              Spacer(),
              Text(
                "\$1700",
                style:  TextStyle(
                  fontWeight:FontWeight.bold,
                  fontSize: 16,
                ),
              ),



              // Text(
              //   review['comment'],
              //   style: const TextStyle(fontSize: 15, color: Colors.black87),
              // ),



            ],
          ),


          const SizedBox(height: 10),


          Text('Shipping Options', style: TextStyle(color: Colors.black,fontSize:23,fontWeight:FontWeight.bold)),


          const SizedBox(height: 10),


          // زر Standard
          GestureDetector(
            onTap: () {
              setState(() {
                selectedMethod = 0;
              });
            },
            child: Container(
              width: 300,
              //height:55,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: selectedMethod == 0 ? const Color(0xFFEAF0FF) : const Color(0xFFF8F6F7),
                borderRadius: BorderRadius.circular(16),
                // border: Border.all(
                //   color: selectedMethod == 0 ? const Color(0xFF2256F2) : Colors.transparent,
                //   width: 2,
                // ),
              ),
              child: Row(
               // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  //if (selectedMethod == 0)
                     Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child:
                      selectedMethod==1 ?Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(10)
                        ),

                      ):

                      Icon(Icons.check_circle, color: Color(0xFF2256F2), size: 24),
                    ),

                  const SizedBox(width: 10,),


                  Text(
                    'Standard',
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),



                  const SizedBox(width: 10,),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(8),
                    ),

                    child: const Text(
                      '5-7 days',
                      style: TextStyle(
                        color: Color(0xFF2256F2),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 100,),

                  Text(
                    'FREE',
                    style: TextStyle(

                      color:Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),




                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // زر Express
          GestureDetector(
            onTap: () {
              setState(() {
                selectedMethod = 1;
              });
            },
            child: Container(
              width: 300,
              //height:55,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: selectedMethod == 0 ?  const Color(0xFFF8F6F7):  const Color(0xFFEAF0FF) ,
                borderRadius: BorderRadius.circular(16),
                // border: Border.all(
                //   color: selectedMethod == 0 ? const Color(0xFF2256F2) : Colors.transparent,
                //   width: 2,
                // ),
              ),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  //if (selectedMethod == 1)
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: selectedMethod==0 ?Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        
                      )
                          :Icon(Icons.check_circle, color: Color(0xFF2256F2), size: 24),
                    ),

                  const SizedBox(width: 10,),


                  Text(
                    'Express',
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),



                  const SizedBox(width: 10,),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(8),
                    ),

                    child: const Text(
                      '1-7 days',
                      style: TextStyle(
                        color: Color(0xFF2256F2),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 100,),

                  Text(
                    '\$12,00',
                    style: TextStyle(

                      color:Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),




                ],
              ),
            ),
          ),


          const SizedBox(height: 10,),

          Row(

            mainAxisAlignment:MainAxisAlignment.spaceBetween,
            children: [

            Text('Payment', style: TextStyle(color: Colors.black,fontSize:23,fontWeight:FontWeight.bold)),
            Customnextbutton(ontap: (){}, icon:Icons.edit)



          ],),

          const SizedBox(height: 15,),


          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total : \$34,00",style: TextStyle(fontSize:25,fontWeight: FontWeight.bold),),//dynamic
              CustomElevatedButtonWidget(

                ontap: (){

                  Navigator.of(context).pushNamed("SettingsAddCardPage");

                },
                text:"Pay",width:95,height:42,
                backgroundColor:Colors.black87,
                Textcolor: Colors.grey,


              ),

            ],
          )







        ],
      ),
    );
  }
}

const List<String> _recentlyViewed = [
  'https://randomuser.me/api/portraits/women/44.jpg',
  'https://randomuser.me/api/portraits/women/45.jpg',
  'https://randomuser.me/api/portraits/women/46.jpg',
  'https://randomuser.me/api/portraits/women/47.jpg',
  'https://randomuser.me/api/portraits/women/48.jpg',
];

const List<Map<String, dynamic>> _wishlist = [
  {
    'img': 'https://images.pexels.com/photos/1139743/pexels-photo-1139743.jpeg?auto=compress&w=200',
    'title': 'Pink Dress',
    'price': 7.00,
    'oldPrice': 12.00,
  },
  {
    'img': 'https://images.pexels.com/photos/1139744/pexels-photo-1139744.jpeg?auto=compress&w=200',
    'title': 'Red Dress',
    'price': 9.00,
    'oldPrice': null,
  },
  {
    'img': 'https://images.pexels.com/photos/1139745/pexels-photo-1139745.jpeg?auto=compress&w=200',
    'title': 'Yellow Dress',
    'price': 5.90,
    'oldPrice': 9.00,
  },
];

class _BottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF2256F2),
      unselectedItemColor: Colors.black38,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_rounded),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border_rounded),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_rounded),
          label: '',
        ),
      ],
      currentIndex: 2,
      onTap: (_) {},
    );
  }
}