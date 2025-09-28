import 'package:flutter/material.dart';

import '../widgets/CustomContainerwithText.dart';
import '../widgets/CustomElevatedButton.dart';
import '../widgets/CustomNextButton.dart';

class CartPage extends StatelessWidget {
  const CartPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
     // bottomNavigationBar: _BottomNavBar(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            
            const Text('Cart', style: TextStyle(color: Colors.black,fontSize:25,fontWeight:FontWeight.bold)),
             SizedBox(width: 10,),
             Container(
               width:27,
                 //height: 20,
                 decoration: BoxDecoration(
                   color:Colors.blueGrey[100] ,
                   
                   borderRadius: BorderRadius.circular(30)
                   
                 ),

                 //عداد السلة ديناميكي
                 child: Center(child: Text('3', style: TextStyle(color: Colors.black,fontSize:20,fontWeight:FontWeight.bold)))),
            
          ],
        ),

        //textAlign: TextAlign.end ,

      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          //CustomTextContainer()
          Customcontainerwithtext(
            title:"Shopping Address",
            topic: "Loren ipsum dolor sit amet",


          ),

          const SizedBox(height: 24),
          // قائمة المنتجات المضافة للسلة
          ..._wishlist.map((item) => Container(   //نعمل شرط يشوف اذا في عناصر او لا ونخلي شنطة الفاضي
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
                    item['img'],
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
                      Text(
                        item['title'],
                        style: const TextStyle( fontSize: 16),
                      ),
                      const SizedBox(height: 10),




                      const SizedBox(height: 30),

                      Row(
                        children: [



                          Text(
                            '\$${item['price']}',
                            style: const TextStyle(fontSize: 20, color: Colors.black87, fontWeight: FontWeight.bold),
                          ),


                          Spacer(),

                          IconButton(onPressed: (){}, icon:Icon(Icons.remove_circle_outline,size:30,color: Color(0xFF2256F2))),

                          Container(
                              width:27,
                              decoration: BoxDecoration(
                                  color:Colors.blueGrey[100] ,

                                  borderRadius: BorderRadius.circular(8)

                              ),

                              //عداد منتجات السله ديناميكي
                              child: Center(child: Text('1', style: TextStyle(color: Colors.black,fontSize:20,fontWeight:FontWeight.bold)))),

                          IconButton(onPressed: (){}, icon:Icon(Icons.add_circle_outline_rounded,size:30,color: Color(0xFF2256F2),))



                        ],
                      )


                    ],
                  ),
                ),

              ],
            ),
          )),

          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total : \$34,00",style: TextStyle(fontSize:25,fontWeight: FontWeight.bold),),//dynamic
              CustomElevatedButtonWidget(

                Textcolor: Colors.white,
                backgroundColor: Color(0xFF2256F2),

                ontap: (){},
                text:"CheckOut",width:100,height:47,),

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